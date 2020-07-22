From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 22 Jul 2020 16:38:42 +0000
Message-ID: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This `security.gnupg` proposal aims at granularly sending, decrypting, and installing secrets (and if need be reloading services depending on them) coming from GnuPG encrypted files put into the Nix store, by leveraging `password-store`, `gpg-agent`, `systemd` and `nix copy`.

Thanks in advance for your feedbacks.

###### Features
- [X] Read from a local `password-store`'s `$PASSWORD_STORE_DIR` or any `.gpg` loadable into the Nix store by any mean available.
- [X] Check at build-time that needed secrets exist (in `config.security.pass.secrets`).
- [X] No need to be able to decrypt the secrets at build-time nor locally.
- [X] Send only secrets actually used (not the whole `password-store`), and do not resend them unless they've changed.
- [X] Load only in RAM the passphrase to use the decrypting OpenPGP key(s) (with `gpg-preset-passphrase`).
- [X] Remove volatile secrets when unconfigured (leveraging `RuntimeDirectory`), or persistent secrets only if their `postStop` is configured to do so.
- [X] Restart or reload only needed services (one file in the Nix store and one `secret-${secret}.service` per entry in `config.security.gnupg.secrets` allow fine grained `postStart`, `after`, `wants`, or `requires`).
- [X] Allow decorating secrets with non-secret bits (using the option `pipe`).
- [X] Simpler setup than using `extraBuiltins.exec` calling `pass` and/or `nixops send-keys`.
- [X] AFAIU, trusting or signing the activated NixOS generation removes the need to verify secrets.
- [X] Use a dedicated `gnupg` user instead of `root` to run `gpg-agent`.
- [X] Provide a helper (`config.security.gnupg.agent.sendKeys`) to send through `ssh` a decrypting key and its password to `gpg-agent`.

###### TODO
1. [ ] Get more real-life tests and feedbacks.
2. [ ] Put the present documentation in the manual.
3. [ ] Write a unit test in `nixos/tests/`.
4. [ ] Test using smartcard on the target machine.

###### Inconvenients
1. An OpenPGP key (preferably dedicated for the task and maybe per target machine) must be generated (with the encryption capability).
2. Encrypted secrets are readable by all users in the Nix store, if this is a concern this can maybe be restricted by leveraging `apparmor` (for which I happen to be proposing the PR https://github.com/NixOS/nixpkgs/pull/93457 ).

###### Example
First just rebuild your configuration without configuring secrets, just to enable `gpg-agent.service`, using:
```
security.gnupg.agent.enable = true;
```
Then make sure secrets are (re)encrypted to the right OpenPGP recipients (eg. `root@example.org`'s key):
```
pass init -p machines/example @admin1@ @admin2@ @root@example.org
```
Now configure and use some secret (eg. `pass hosts/foo/transmission/settings.json`) :
```
{ config, lib, pkgs, ... }:
let inherit (config.security.gnupg) secrets; in
{
# Although it is a path, it is used by `security.gnupg`
# so that only needed `.gpg` files within it will go into the Nix store
# (unless it is set to a path beginning by an entry of the `flake.nix`'s `inputs`,
# in which case it is already inside the Nix store).
security.gnupg.store = .password-store/hosts/example;

# root:root ownership with 400 mode by default
security.gnupg.secrets."transmission/settings.json" = {};

# Enable gpg-agent.service and the security.gnupg.agent.sendKeys script
# to send the encrypt subkey specified by its keygrip
# (obtained with: gpg --list-secret-keys --with-keygrip --with-keygrip)
security.gnupg.agent = {
  # Activate `gpg-agent` on the target host.
  # Unless you choose to [forward the agent](https://wiki.gnupg.org/AgentForwarding)
  # of the orchestrating host, to `/var/lib/gnupg/.gnupg/S.gpg-agent`.
  enable = true;
  keyring."9AA84E6F6D71F9163C46BF396B141A0806219077" = {
    # Defaults to config.security.gnupg.store + "/keygrip/9AA84E6F6D71F9163C46BF396B141A0806219077.gpg"
    passwordGpg = .password-store/hosts/example/root.pass.gpg;
  };
};

# It's not needed here because `credentialsFile` is set up by the `root` user
# but for some services their user would have to be added to the `keys` group.
#users.users.transmission.extraGroups = [ config.users.groups.keys.name ];

systemd.services.transmission = {
  after = [ secrets."transmission/settings.json".service ];
  # No reload for transmission: always restart if the secret has changed.
  # Use `wants` and `security.gnupg.secrets."path/to/secret".systemdConfig.postStart`
  # for a service that can be reloaded.
  requires = [ secrets."transmission/settings.json".service ];
};

services.transmission = {
  enable = true;
  credentialsFile = secrets."transmission/settings.json".path;
};
}
```
###### Without a `flake.nix`
From there you can use `<nixpkgs/nixos>` as usual, interleaving a call to `sendKeys`:
```
nix-build ./nixos.nix -A system -o nixos
nix copy --to ssh://root@example.org --substitute-on-destination ./nixos
nix-build ./nixos.nix -A security.gnupg.agent.sendKeys -o sendKeys && ./sendKeys/bin/gnupg-agent-sendKeys
ssh root@example.org "
 nix-env --profile /nix/var/nix/profiles/system --set $(readlink -m ./nixos) &&
 /nix/var/nix/profiles/system/bin/switch-to-configuration switch"
```
Logged in as `root@example.org`, you can then list the systemd units responsible to install those secrets with:
```
systemctl list-units 'secret-*' --all
```
and check the ones decrypted on the default destination, like so:
```
ls -l /run/keys/gnupg/**/file
```
###### With a `flake.nix`
```
{
inputs.nixpkgs.url = "flake:nixpkgs";
inputs.flake-utils.url = "github:numtide/flake-utils";
inputs.pass = { type = "path"; path = "./pass"; flake = false; };
outputs = inputs:
  {
    # Usage: nix -L build .#nixosConfigurations.$hostName.config.system.build.toplevel
    nixosConfigurations = builtins.mapAttrs (hostName: hostConfig:
      let cfg = import hostConfig { inherit inputs; }; in
      import (inputs.nixpkgs + "/nixos/lib/eval-config.nix") (cfg // {
        extraArgs = {
          inherit hostName inputs;
          hosts = inputs.self.nixosConfigurations;
        } // (cfg.extraArgs or {});
        modules = cfg.modules ++ [({pkgs, ...}: {
          nix.extraOptions = "experimental-features = nix-command flakes";
          security.gnupg.store = inputs.pass + "/hosts/${hostName}";
        })];
      }))
      {
        losurdo = hosts/losurdo.nix;
        mermet  = hosts/mermet.nix;
      };
  }
  // inputs.flake-utils.lib.eachDefaultSystem (system:
    let pkgs = inputs.nixpkgs.legacyPackages.${system}; in
    {
    apps = builtins.mapAttrs (hostName: { config, ... }: let
      system = config.system.build.toplevel;
      target = "root@${config.networking.hostName}.${config.networking.domain}";
      profile = "/nix/var/nix/profiles/system";
      in rec {

      # Usage: nix run .#$hostName.switch
      "switch" = {
        type = "app";
        program = (pkgs.writeShellScript "switch" ''
          set -eux
          nix-store --add-root hosts/${hostName}.root --indirect --realise ${system}
          nix copy --to ssh://'${target}' --substitute-on-destination ${system}

          ${sendkeys.program}

          ssh '${target}' \
            nix-env --profile '${profile}' --set '${system}' '&&' \
            '${profile}'/bin/switch-to-configuration switch
        '').outPath;
      };

      # Usage: nix run .#$hostName.sendkeys
      "sendkeys" = {
        type = "app";
        program = config.security.gnupg.agent.sendKeys + "/bin/gnupg-agent-sendKeys";
      };
    }) inputs.self.nixosConfigurations;}
  );
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93659
base-commit: ba01940fd2ff4727d93d25a31710d287b4f5d393
