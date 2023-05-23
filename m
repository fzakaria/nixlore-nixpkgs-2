From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: thelounge
Date: Tue, 23 May 2023 15:05:12 +0000
Message-ID: <233630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233630
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```
$ nix build --no-link -f https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-23.05.tar.gz thelounge
```

### Build log

```
linking bin 'thelounge'
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/helper.js b/src/helper.js
|index 27352b53..7078e4c5 100644
|--- a/src/helper.js
|+++ b/src/helper.js
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
/nix/store/08wcfajdgcs02ivzwsl0bgg2x5jjf0vp-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
```

### Additional context

The failure above applies to both `x86_64-linux` and `aarch64-linux` builders.

### Notify maintainers

@winterqt

### Metadata

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 22.11 (Raccoon), 22.11.4286.7dc71aef32e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233630
