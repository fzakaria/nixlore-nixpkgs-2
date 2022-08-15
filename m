From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: find-tarballs.nix not including patches
Date: Mon, 15 Aug 2022 18:56:20 +0000
Message-ID: <186831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186831
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The script https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/find-tarballs.nix should report all sources used to build a package. It currently lacks support for patches?

If we run find-tarballs on nethack, we should find the patch defined in nethack https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/nethack/default.nix#L27-L34 named `81d73ce417dda6a98e2e918e06922e68b67c53f7.patch`

### Steps To Reproduce
```
nix-instantiate --json --eval --strict "<nixpkgs/maintainers/scripts/find-tarballs.nix>" --arg expr "(import <nixpkgs>{}).nethack" | nix-shell -p jq --run jq | grep "81d73ce417dda6a98e2e918e06922e68b67c53f7.patch"```
### Expected behavior

we should get the url to download `81d73ce417dda6a98e2e918e06922e68b67c53f7.patch` in the output, along with its name, hash and type.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220808.39d7f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8dvbcv90f940fg9biwz42xbh5d3xpjav-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186831
