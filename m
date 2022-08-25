From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Thu, 25 Aug 2022 15:02:26 +0000
Message-ID: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm` like `nix-build '<nixpkgs>' -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm`

### Build log
```
$ cd $NIXPKGS && git rev-parse HEAD 
875ec512e671b9073b44d812826744def79888f9
$ # $NIXPKGS is from cloning master 2022-08-25
$ nix-build $NIXPKGS -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm --show-trace
-show-trace
error: attribute 'runtimeShell' missing

       at /home/cody/sources/nixpkgs/pkgs/top-level/all-packages.nix:892:17:

          891|       substitutions = {
          892|         shell = targetPackages.runtimeShell;
             |                 ^
          893|         passthru.tests = tests.makeWrapper;

       … while evaluating the attribute 'shell' of the derivation 'hook'

       at /home/cody/sources/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'elm-static-aarch64-unknown-linux-musl-0.19.1'

       at /home/cody/sources/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

```
### Additional context

Related issues: #116207

Note that building elm-format with cross compiling worked just fine (I haven't rebuilt with latest master yet, but I bet it builds there too):
```nix
nix-build '<nixpkgs>' -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm-format
m-format
/nix/store/6vk7m4lg64022gpl5zwyanl0chndr5jv-elm-format-static-aarch64-unknown-linux-musl-0.8.5
```
In [this related issue](https://github.com/NixOS/nixpkgs/issues/133113) it says:

> "Moving makeWrapper to nativeBuildInput might help for this." (and it did)

So I tried to understand the fix in #104775

I wasn't quite sure what this meant for the elm package specifically, but I tried:
```nix
```diff
modified   pkgs/development/compilers/elm/default.nix
@@ -10,7 +10,7 @@ let
   hsPkgs = self: pkgs.haskell.packages.ghc8107.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
     let elmPkgs = rec {
-      elm = overrideCabal (drv: {
+      elm' = overrideCabal (drv: {
         # sadly with parallelism most of the time breaks compilation
         enableParallelBuilding = false;
         preConfigure = fetchElmDeps {
@@ -18,7 +18,7 @@ let
           elmVersion = drv.version;
           registryDat = ./registry.dat;
         };
-        buildTools = drv.buildTools or [] ++ [ pkgs.makeWrapper ];
+        buildTools = drv.buildTools or [];
         jailbreak = true;
         postInstall = ''
           wrapProgram $out/bin/elm \
@@ -29,7 +29,8 @@ let
         homepage = "https://elm-lang.org/";
         license = licenses.bsd3;
         maintainers = with maintainers; [ domenkozar turbomack ];
-      }) (self.callPackage ./packages/elm.nix { });
+      }) (self.callPackage ./packages/elm.nix {  });
+      elm = elm'.overrideAttrs(o: { nativeBuildInputs = [ pkgs.makeWrapper ];});
```

### Notify maintainers
@domenkozar  @turboMaCk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/x39agmpkj35mhxk3dib0z8cv6pylmad8-bash-interactive-5.1-p16-dev
copying path '/nix/store/x39agmpkj35mhxk3dib0z8cv6pylmad8-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220814.b02538b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188296
