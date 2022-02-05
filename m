From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage output requisites on deps modules needlessly
Date: Sat, 05 Feb 2022 05:13:39 +0000
Message-ID: <157985.c1030528920@nixpkgs.nixlore.dev>
In-Reply-To: <157985@nixpkgs.nixlore.dev>
References: <157985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157985#issuecomment-1030528920
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, this actually was a honest mistake as expected, but somewhere I didn't expect and I feel a bit stupid: the generated files actually contain the $deps path.. in the source field of one of the files:
`result/build/static/js/2.00511dd5.chunk.js.map`:
```
{
  "version": 3,
  "sources": [
...
    "../../../../../nix/store/5xcl8bbmxclfk1dlyr2v0fpxcc2lws4z-ui-modules-0.0.6/node_modules/@babel/runtime/regenerator/index.js",
...
```

Since I have no clue at all if that file is actually required, it really looks like a job for remove-references-to...
For archival, here's my fix:
```diff
diff --git a/pkgs/rmfakecloud/default.nix b/pkgs/rmfakecloud/default.nix
index eb73f2c..0b1033d 100644
--- a/pkgs/rmfakecloud/default.nix
+++ b/pkgs/rmfakecloud/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchFromGitHub, buildGo117Package, mkYarnPackage }:
+{ stdenv, fetchFromGitHub, buildGo117Package, mkYarnPackage
+# cleanup yarn including source path in a file pulling dependencies
+, removeReferencesTo
+}:
 
 let
   pname = "rmfakecloud";
@@ -27,13 +30,18 @@ let
       yarn build --offline --frozen-lockfile --ignore-engines --ignore-scripts
     '';
     installPhase = ''
+      # the sources array of this map contains path to the modules, bringing
+      # it in the cosure when we couldn't care less
+      find build -type f -name "*chunk.js.map" -exec \
+        ${removeReferencesTo}/bin/remove-references-to -t "$modules" {} +
+
       # we only care about the build dir here.
       mkdir -p $out
       mv build $out/

```
And I've also added an explicit check to make sure it doesn't creep back in:
```diff
diff --git a/pkgs/rmfakecloud/default.nix b/pkgs/rmfakecloud/default.nix
index 0b1033d..a08908a 100644
--- a/pkgs/rmfakecloud/default.nix
+++ b/pkgs/rmfakecloud/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchFromGitHub, buildGo117Package, mkYarnPackage
 # cleanup yarn including source path in a file pulling dependencies
 , removeReferencesTo
+# for explicit allowedReferences
+, glibc, iana-etc, tzdata, mailcap
 }:
 
 let
@@ -55,6 +57,8 @@ in
 buildGo117Package rec {
   inherit pname version src;
 
+  allowedReferences = [ glibc iana-etc tzdata mailcap ];
+
   postPatch = ''
     substituteInPlace Makefile --replace 'GOFILES += $(ASSETS)' '#GOFILES += $(ASSETS)'
     cp -r ${yarnDeps}/build/. ui/build
```

So it turns out nix was right! Good job all, closing this :)
