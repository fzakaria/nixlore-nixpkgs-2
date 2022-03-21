From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.4.6 -> 3.5.0
Date: Mon, 21 Mar 2022 17:21:20 +0000
Message-ID: <165036.c1074185450@nixpkgs.nixlore.dev>
In-Reply-To: <165036@nixpkgs.nixlore.dev>
References: <165036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165036#issuecomment-1074185450
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update patch:
```
diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index d84377f0945..8e85e4424b6 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, nodejs-slim, mkYarnPackage, fetchFromGitHub, bundlerEnv, nixosTests
 , yarn, callPackage, imagemagick, ffmpeg, file, ruby_3_0, writeShellScript
 , fetchYarnDeps, fixup_yarn_lock
+, fetchpatch

   # Allow building a fork or custom version of Mastodon:
 , pname ? "mastodon"
@@ -16,6 +17,13 @@ stdenv.mkDerivation rec {
   # Putting the callPackage up in the arguments list also does not work.
   src = if srcOverride != null then srcOverride else callPackage ./source.nix {};

+  patches = [
+    (fetchpatch {
+      url = "https://github.com/mastodon/mastodon/commit/b8e4b02894c65adce9100e11ae0fcd5b9cc236ce.patch";
+      sha256 = "sha256-FPbi1HP4IhAxvgGwaonK7w0ayL9avMvwR1P5aRYpRBE=";
+    })
+  ];
+
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
     sha256 = "sha256:0kjrzjcr5p5lx2bn6jh105ma57302yxafxc6yyw3rgy9k118n93k";
@@ -45,7 +53,7 @@ stdenv.mkDerivation rec {
     pname = "${pname}-modules";
     inherit src version;

-    nativeBuildInputs = [ fixup_yarn_lock mastodon-gems nodejs-slim yarn ];
+    nativeBuildInputs = [ fixup_yarn_lock nodejs-slim yarn mastodon-gems mastodon-gems.wrappedRuby ];

     RAILS_ENV = "production";
     NODE_ENV = "production";
@@ -55,8 +63,13 @@ stdenv.mkDerivation rec {
       fixup_yarn_lock ~/yarn.lock
       yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
       yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+
+      patchShebangs ~/bin
       patchShebangs ~/node_modules

+      # skip running yarn install
+      rm -rf ~/bin/yarn
+
       OTP_SECRET=precompile_placeholder SECRET_KEY_BASE=precompile_placeholder \
         rails assets:precompile
       yarn cache clean --offline

```
