From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pam: add support for pam_gnupg
Date: Fri, 11 Sep 2020 01:10:19 +0000
Message-ID: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds support for [pam-gnupg](https://github.com/cruegge/pam-gnupg) to the pam
module. This PR depends on #78143.

###### How I'm using this

In `configuration.nix`:
```nix
  security = {
    pam = {
      services =
        let defaults = {
              gnupg = {
                enable = true;
                noAutostart = true;
                storeOnly = true;
              };
            };
        in {
          login = defaults;
          i3lock = defaults;
          i3lock-color = defaults;
        };
    };
  };
```
(The interface for the pam module is pretty rough, but at least this PR
doesn't make things worse).

In `home.nix`:
```nix
    home.file.".pam-gnupg".text = ''
      <keygrips go here>
    '';
    services.gpg-agent = {
      enable = true;
      enableSshSupport = true;
      extraConfig = ''
        allow-preset-passphrase
      '';
      maxCacheTtl = 168000; # preset passphrase from pam-gnupg expires after max-cache-ttl
      maxCacheTtlSsh = 168000;
    };
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97726
base-commit: e61c9d185d3e56e45a78cd7dd81385c38028a209
