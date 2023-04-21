From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify, can't override nss
Date: Fri, 21 Apr 2023 13:53:57 +0000
Message-ID: <227449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227449
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm overriding nss package to nss_latest for spotify to be able to open links in firefox. After updating inputs for my config fails.
I have `(pkgs.spotify.override {nss = pkgs.nss_latest;});` in config.

### Steps To Reproduce
Steps to reproduce the behavior:
1. override nss for spotify
2. try to rebuild config


### Expected behavior
Nss should get overridden successfully, not fail.

### Screenshots
![obraz](https://user-images.githubusercontent.com/28183516/233651249-72990a00-02d6-46da-b462-77c3f00e42fb.png)

### Additional context
It seems to be caused by commit adding support for macos. It seems I can only override default.nix arguments which are now `{ lib, stdenv, callPackage }:`

### Notify maintainers

@Enzime 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-zen1, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227449
