From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --flake <remote-flake-url> doesn't seem to work
Date: Sat, 26 Mar 2022 10:19:15 +0000
Message-ID: <165828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165828
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
$ nixos-rebuild switch --flake sourcehut:~eliasnaur/cattle
building the system configuration...
error: input 'sourcehut:~eliasnaur/cattle#nixosConfigurations."themachine".config.system.build.toplevel' is unsupported
```

However,

```
$ nix flake show sourcehut:~eliasnaur/cattle
sourcehut:~eliasnaur/cattle/b173e2913820ee767d8cd959bdd82d9275a2dce4
├───nix: unknown
└───nixosConfigurations
    └───themachine: NixOS configuration
```

and `nixos-rebuild switch` on a local checkout  does work:

```
$ nixos-rebuild switch --flake ~e/proj/cattle
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for e...
setting up tmpfiles
```

### Expected behavior
I expected all flake URLs to work when passed to `nixos-rebuild switch`. It appears to only work for local flakes.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11.336646.d2caa937753, nixos-unstable-22.05pre362644.1ec61dd4167"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165828
