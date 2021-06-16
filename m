From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build` hides the exit code of `nix build`
Date: Wed, 16 Jun 2021 09:08:26 +0000
Message-ID: <127062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127062
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `nixos-rebuild build` with a broken config returns exit code 0 even though error messages are printed.

**To Reproduce**
Steps to reproduce the behavior:
1. add a small mistake to your configuration.nix, for example define an option twice in the same file, use an undefined variable, ...
2. run `nixos-rebuild build` 
3. run `echo $?` to see the exit code

**Expected behavior**
The exit code should be non zero (as it is with `nixos-rebuild switch` with the same error in the config)

**Screenshots**
 NA

**Additional context**
I am using flakes for my system config but I assume the bug is inherent to the nixos-rebuild script. I did not test this with a legacy configuration.

**Notify maintainers**
The script is developed inside nixpkgs and there is no meta info for the derivation (I could not find it at least)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - channels(luc): `""`
 - nixpkgs: `/nix/store/v13yb14bkddyc1rxlrna5j3441pyh0r8-source`
```

Maintainer information:
NA

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127062
