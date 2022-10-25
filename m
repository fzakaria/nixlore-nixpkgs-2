From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv doesn't work with local "unbuilt" gems ("path" source)
Date: Tue, 25 Oct 2022 18:11:41 +0000
Message-ID: <197556.c1290958539@nixpkgs.nixlore.dev>
In-Reply-To: <197556@nixpkgs.nixlore.dev>
References: <197556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197556#issuecomment-1290958539
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it would be not impossible to remove BUNDLE_GEMFILE from the wrapper, but at the expense of making installPhase in derivations a bit more drawn out. For example

```
diff --git a/pkgs/tools/networking/maphosts/default.nix b/pkgs/tools/networking/maphosts/default.nix
index 6632485b709..acf9cf779d8 100644
--- a/pkgs/tools/networking/maphosts/default.nix
+++ b/pkgs/tools/networking/maphosts/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, bundlerEnv, ruby, bundlerUpdateScript }:
+{ stdenv, lib, bundlerEnv, makeWrapper, ruby, bundlerUpdateScript }:
 
 let
   env = bundlerEnv {
@@ -10,11 +10,14 @@ in stdenv.mkDerivation {
   pname = "maphosts";
   version = env.gems.maphosts.version;
 
+  nativeBuildInputs = [ makeWrapper ];
+
   dontUnpack = true;
 
   installPhase = ''
     mkdir -p "$out/bin"
-    ln -s "${env}/bin/maphosts" "$out/bin/maphosts"
+    makeWrapper "${env}/bin/maphosts" "$out/bin/maphosts" \
+      --set BUNDLE_GEMFILE ${env.confFiles}/Gemfile
   '';
 
   passthru.updateScript = bundlerUpdateScript "maphosts";

``` 

Has to be said that wrapping a wrapper doesn't feel _good_, but in the grand scheme of things it's probably not a really big deal

Another approach might be to change the wrapper to be something like

```
ENV["BUNDLE_GEMFILE"] = #{gemfile.dump} unless ENV.key?('IN_NIX_SHELL')
```

though again I'm dubious about this, because it introduces differences between nix-shell and regular derivations
