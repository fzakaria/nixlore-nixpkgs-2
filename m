From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages: multistate-0.8.0.4 broken
Date: Tue, 27 Dec 2022 13:32:44 +0000
Message-ID: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

I don't exactly know. I only wanted to update my packages as always without changes.

```
nix-env -irf packages.nix
```

with 

https://github.com/andys8/dotfiles/blob/4af4ac97b589ed4e55ee7cb6fd96950cf5b82e4b/nix/packages.nix

### Build log
```
error: Package ‘multistate-0.8.0.4’ in /nix/store/ppy7bhb52mp9dq71akypl9jn05msg6cp-nixpkgs/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:197386 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Additional context

![image](https://user-images.githubusercontent.com/13085980/209673803-a0478f3d-37c8-4cfd-9285-cf725e01eecb.png)


### Notify maintainers

Unknown

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-53-generic, Linux Mint, 21 (Vanessa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(as): `"nixpkgs"`
 - nixpkgs: `/home/as/.nix-defexpr/channels/nixpkgs`
```


## Update

Found https://github.com/NixOS/nixpkgs/blob/2819a437f7a96e42c874b7e97702263ba111ca71/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml and https://github.com/NixOS/nixpkgs/blob/2819a437f7a96e42c874b7e97702263ba111ca71/pkgs/development/haskell-modules/HACKING.md. Not sure how this is solved in general. Maintainers need to make sure their projects compile for different ghc versions? Or what changed? Or is there a CI job that tells the reason why a package is broken in more detail?

## Update 2

* https://github.com/cdepillabout/nix-haskell-updates-status
* https://packdeps.haskellers.com/reverse/multistate

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207971
