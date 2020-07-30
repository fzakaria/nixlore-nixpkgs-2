From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell generic builder is strict in all the optionalAttrs
Date: Thu, 30 Jul 2020 16:25:23 +0000
Message-ID: <94246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94246
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I believe the way the various stage overrides were implemented using [set extensions calls with `optionalAttrs` at the end of the generic builder](../blob/1fc4013/pkgs/development/haskell-modules/generic-builder.nix#L646) has the unintended consequence of making these all strict at the level of the derivation itself.

That is, the final expressions like
```
...
// optionalAttrs (postInstall != "")    { inherit postInstall; }
...
```
extend the derivation set, so they need to be evaluated to the point of their attribute names if any part of the derivation is accessed. The means that the arguments like `postInstall` are full forced in order to compare to `""`.

This causes top-level haskell breakage when there is any quoting that references a broken package.

### To Reproduce

Here is a simple example using the current haskell-updates

```
$ [tyson@tux:~/nixpkgs]$ nix build -I nixpkgs=. --argstr crossSystem powerpc64le-linux nixpkgs.haskell.packages.ghc8101
error: Package ‘z3-4.8.7’ in /home/tyson/nixpkgs/pkgs/applications/science/logic/z3/default.nix:36 is not supported on ‘powerpc64le-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

When you run with `--show-trace` and dig through it, `z3` is getting evaluated as the `cryptol` package (which is actually marked as broken) has a [configuration-common override](
../blob/1fc4013/pkgs/development/haskell-modules/configuration-common.nix#L776) that quotes the `z3` package

```
    postInstall = drv.postInstall or "" + ''
      for b in $out/bin/cryptol $out/bin/cryptol-html; do
        wrapProgram $b --prefix 'PATH' ':' "${pkgs.lib.getBin pkgs.z3}/bin"
      done
    '';
```

###  Expected behavior

The `z3` package should not have any effect on a request for `ghc` as it is not a dependency.

### Additional context

I believe the safe way to test if arguments were passed or defaulted is to check if they are in `args` as it is strictly the ones that were passed

```
nix-repl> example = { value ? throw "evaluated" } @ args: if args ? value then "provided" else "not provided"
nix-repl> example { }
"not provided"
nix-repl> example { value = throw "looked"; }
"provided"
```

I'll put together a pull request.

### Notify maintainers

@peti @Infinisil @jmininger as writer of original lines and people who have made recent larger modifications to the generic builder

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - channels(tyson): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94246
