From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Fri, 28 Mar 2025 19:23:33 +0000
Message-ID: <130556.c2762237786@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-2762237786
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a more flexible workaround for local packages:

1. If you use `cabal`, in the `.cabal` file, put `build-tool-depends` and `build-tools` under a flag.
1. If you use `hpack` or `stack`, in the `package.yaml` file, put `build-tool-depends` and `build-tools` under a flag.
2. If you use `stack`, in the `stack.yaml` file, set the flag.
3. If you use `cabal`, in the `cabal.project`, set the flag.
4. Alternatively, if you use `cabal`, in a `.nix` file, wrap `cabal-install` to set the flag.
5. (slightly offtop) If you build the local package via `callCabal2nix` or via `haskell-flake` (that implicitly calls `callCabal2nix`), in the `.nix` file, override the local package derivation to add `alex` and `happy` to `extraBuildTools`.

## `.cabal`:

```cabal
Flag nix
    Description: In a Nix environment.
    Default: False
    Manual: True

...

library libName
    ...
    if !flag(nix)
      build-tool-depends:  alex:alex, happy:happy, BNFC:bnfc
```

## `package.yaml`

```yaml
...
flags:
  nix:
    description: In a Nix environment.
    default: false
    manual: true

when:
  - condition: "!flag(nix)"
    build-tools:
      - alex:alex
      - happy:happy
      - BNFC:bnfc
...
```

## `stack.yaml`

```yaml
resolver: ghc-9.10.1
...
flags:
  package-name:
    nix: true
```

Replace `package-name` with the name of the package for which you set the flag.

(slightly offtop) Here, I chose `ghc-9.10.1` as a resolver because I had `ghcWithPackages` in my `devShell` and didn't want `stack` to provide any packages from a snapshot. Use a resolver that corresponds to the GHC available in your `devShell`.

## `cabal.project`

```
package package-name
  flags: +nix
```

Replace `package-name` with the name of the package for which you set the flag.

## `.nix`

```nix

devTools =
    let
      output = config.haskellProjects.default.outputs;
      wrapTool =
        pkgsName: pname: flags:
        let
          pkg = pkgs.${pkgsName};
        in
        pkgs.symlinkJoin {
          name = pname;
          paths = [ pkg ];
          meta = pkg.meta;
          version = pkg.version;
          buildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/${pname} \
              --add-flags "${flags}"
          '';
        };
    in
    {
      inherit (output.finalPackages) alex happy;

      bnfc = output.finalPackages.BNFC;
      
      cabal = wrapTool "cabal-install" "cabal" "-v0 -fnix";

      stack = wrapTool "stack" "stack" "--no-nix --system-ghc --no-install-ghc";

      ghc = builtins.head (
        builtins.filter (
          x: pkgs.lib.attrsets.isDerivation x && pkgs.lib.strings.hasPrefix "ghc-" x.name
        ) output.devShell.nativeBuildInputs
      );

      inherit (haskellPackages) haskell-language-server;
    };

ghcVersion = "9101";

haskellPackages = pkgs.haskell.packages."ghc${ghcVersion}";

# haskell-flake specific

haskellProjects.default = {
  basePackages = haskellPackages.override {
      # If need to remove dependency bounds
      # https://github.com/balsoft/lambda-launcher/blob/c4621b41989ff63b7241cf2a65335b4880f532e0/flake.nix#L17-L23
      overrides =
        self: super:
        let
          # Simply use Hackage instead of overriding all-cabal-hashes (~2GB unpacked)
          # https://github.com/NixOS/nixpkgs/blob/21d55dd87e040944379bfe0574d9e24caf3dec20/pkgs/development/haskell-modules/make-package-set.nix#L28
          packageFromHackage =
            pkg: ver: sha256:
            super.callHackageDirect { inherit pkg ver sha256; } { };
        in
        {
          # build tools

          alex = packageFromHackage "alex" "3.5.2.0" "sha256-hTkBDe30UkUVx1MTa4BjpYK5nyYlULCylZEniW6sSnA=";
          BNFC = super.callCabal2nix "BNFC" "${inputs.bnfc}/source" { };
          happy = packageFromHackage "happy" "2.1.5" "sha256-rM6CpEFZRen8ogFIOGjKEmUzYPT7dor/SQVVL8RzLwE=";

          # indirect dependencies

          ## needed by happy

          happy-lib =
            packageFromHackage "happy-lib" "2.1.5"
              "sha256-XzWzDiJUBTxuliE5RN6MOeIdKzQQD1NurDrtZ/dW4OQ=";
        };
    };

  settings =
      let
        default = {
          haddock = false;
          check = false;
        };
      in
      {
        # local packages

        package-name = default // {
          extraBuildTools = with devTools; [
            alex
            happy
            bnfc
          ];
        };
}
```

This code is [haskell-flake](https://github.com/srid/haskell-flake)-specific.

You can replace `output.devShell` with a [shellFor](https://nixos.wiki/wiki/Haskell#Using_shellFor_.28multiple_packages.29) derivation.

## `devShell`

You can add all these `devTools` to your `devShell`.

## Make `build-tool-depends` visible to your build tool

If you want to make `cabal` or `stack` see `happy` and `alex` outside of a devshell, you can add the `--prefix` argument:

```
wrapProgram $out/bin/${pname} \
     --add-flags "${flags}" \
     --prefix PATH : ${pkgs.lib.makeBinPath (with devTools; [ alex happy ])}
```
