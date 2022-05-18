From: "tysonzero" <tysonzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS broken due to missing exceptions_0_10_4 attribute
Date: Wed, 18 May 2022 16:22:09 +0000
Message-ID: <173510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173510
X-GitHub-Login: tysonzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. build `pkgs.haskell.packages.ghcjs810` or `pkgs.haskell.packages.ghcjs810.<some-package>`

### Build log
```
error: attribute 'exceptions_0_10_4' missing

       at /nix/store/57zwl7b883kkya60akvg6wssl1qkxwl5-source/pkgs/development/haskell-modules/configuration-ghcjs.nix:28:26:

           27|   stm = doJailbreak self.stm_2_5_0_2;
           28|   exceptions = dontCheck self.exceptions_0_10_4;
             |                          ^
           29|
       Did you mean exceptions_0_10_5?
```
### Notify maintainers
@sternenseemann @Gabriella439 @dfordivam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1004-aws, Ubuntu, 22.04 (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173510
