From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] chromium-extensions: move source to top level
Date: Mon, 14 Sep 2020 22:51:10 +0000
Message-ID: <98014.patch.a969ae56986a@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/a969ae56986a70137b895d3f15f60ca9c7c014e3
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an artifact of an earlier revision in which I was going to put a
nix-support folder in each extension rather than have a separate
chromium-extensions derivation. It was a lot simpler but didn't work because
chromium ignores multiple --load-extension flags.
---
 pkgs/applications/networking/browsers/chromium/plugins.nix  | 2 +-
 .../networking/browsers/ungoogled-chromium/plugins.nix      | 2 +-
 pkgs/misc/chromium-extensions/build-chromium-extension.nix  | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index 75e88e6cfcb8..1eb29b4db101 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -90,7 +90,7 @@ let
   extensions = stdenv.mkDerivation {
     name = "chromium-extensions";
     builder = let
-      extpaths = strings.concatMapStringsSep "," (pkg: pkg + "/lib") enableExtensions;
+      extpaths = concatStringsSep "," enableExtensions;
     in pkgs.writeScript "builder.sh" ''
       source $stdenv/setup
 
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
index 75e88e6cfcb8..4939dd94135f 100644
--- a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
@@ -90,7 +90,7 @@ let
   extensions = stdenv.mkDerivation {
     name = "chromium-extensions";
     builder = let
-      extpaths = strings.concatMapStringsSep "," (pkg: pkg + "/lib") enableExtensions;
+      extpaths = strings.concatStringsSep "," enableExtensions;
     in pkgs.writeScript "builder.sh" ''
       source $stdenv/setup
 
diff --git a/pkgs/misc/chromium-extensions/build-chromium-extension.nix b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
index e49724547f63..4efb979a7d53 100644
--- a/pkgs/misc/chromium-extensions/build-chromium-extension.nix
+++ b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
@@ -19,15 +19,15 @@
       installPhase = ''
         runHook preInstall
 
-        mkdir -p $out/lib
-        cp -r . $out/lib
+        mkdir -p $out
+        cp -r . $out
 
         runHook postInstall
       '';
 
       doInstallCheck = true;
       installCheckPhase = ''
-        test -e $out/lib/manifest.json || (echo "INVALID EXTENSION: missing manifest.json" && exit 1)
+        test -e $out/manifest.json || (echo "INVALID EXTENSION: missing manifest.json" && exit 1)
       '';
     });
 }
