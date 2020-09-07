From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iso: error nixos-install with nur packages
Date: Mon, 07 Sep 2020 15:45:08 +0000
Message-ID: <97369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97369
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error nixos-install with nur packages:
```
sudo nixos-install --no-root-passwd --root /mnt --show-trace
```
```
building the configuration in /mnt/etc/nixos/configuration.nix...
error: --- BadStorePath ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
path '/mnt/nix/store/cszhqirvqggzr9g7zqjn7q326q1cvldj-source' is not in the Nix store
------------------------------------------------------------------------------------------------- show-trace -------------------------------------------------------------------------------------------------
trace: while evaluating the attribute 'nur.repos.izorkin.oh-my-zsh-custom'
at: (30:45) in file: /mnt/etc/nixos/configuration.nix

    29|   nix = { gc.automatic = false; optimise.automatic = true; readOnlyStore = true; useSandbox = true; package = pkgs.nixStable; };
    30|   nixpkgs.config.packageOverrides = pkgs: { nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") { inherit pkgs; }; };
      |                                             ^
    31|   security.sudo = { enable = true; wheelNeedsPassword = false; };

```
**To Reproduce**
Install NixOS with this configuration:
```
...
  nixpkgs.config.packageOverrides = pkgs: { nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") { inherit pkgs; }; };

  programs = {
    zsh = {
      ohMyZsh = { enable = true; custom = "${pkgs.nur.repos.izorkin.oh-my-zsh-custom}"; theme = "rkj-mod"; plugins = [ "git" "sudo" ]; };
    };
  };

...
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.6, NixOS, 20.09pre242481.0ecc8b9a56a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97369
