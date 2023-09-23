From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Implement check to disallow `pkgs/by-name` package definitions in `all-packages.nix` with an empty argument
Date: Sat, 23 Sep 2023 00:43:08 +0000
Message-ID: <256792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256792
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR extends the `nixpkgs-check-by-name` tool to allow checking that packages in `pkgs/by-name` cannot also have a definition in `all-package.nix` with an empty attribute set.

In order to allow a smooth CI change, the check is not enabled by default for now. It has to be enabled with `--version v1`. I will update CI to use this in a future PR. This PR here only updates the tool to support this new check. This way we sidestep the problem of https://github.com/NixOS/nixpkgs/issues/256788 for now.

### Example

If `pkgs/by-name/fo/foo` exists, this would be disallowed in `all-packages.nix`:
```nix
  foo = callPackage ../by-name/fo/foo/package.nix { };
```

because the second `callPackage` argument is an empty attribute set.

### RFC relation

This notably is a minor violation of what [RFC 140 specifies](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#semantics):

> Optionally there may also be an overriding definition of `pkgs.${name}` in `pkgs/top-level/all-packages.nix` equivalent to
> ```nix
> pkgs.callPackage pkgs/by-name/${shard}/${name}/package.nix args
> ```
>
> **with an arbitrary `args`**.

However I don't think there's a good reason this shouldn't be done. 

By disallowing empty arguments, we can be sure that new packages that don't need any arguments aren't unnecessarily added to `all-packages.nix`.

Furthermore, we can ensure that if packages are refactored to not need custom arguments anymore, they get removed from `all-packages.nix`, and don't linger around unnecessarily.

I asked whether anybody had any problems with this [on Matrix](https://matrix.to/#/!djTaTBQyWEPRQxrPTb:nixos.org/$Cpw5kqfYeOHPkxkd8ysGK5OPsQJXQ18Fblx8r8wX5Mw?via=nixos.org&via=matrix.org&via=nixos.dev) and in the last [NAT meeting](https://github.com/nixpkgs-architecture/meetings/blob/master/2023-10-03.md), but there were none.

## Things done

- [x] Wrote a test
- [x] Ensure that CI can handle old and new Nixpkgs regarding the new `_internalCallByNamePackageFile` that is necessary to perform this check
  - This turns out to not be a problem, because we'll always run _older_ versions of the tool on potentially _newer_ versions of Nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256792
base-commit: 052489e6175d81633df034210a73ec0fc5e33c98
