From: "jmc-figueira" <jmc.figueira@campus.fct.unl.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Mon, 18 Oct 2021 00:02:26 +0000
Message-ID: <142042.patch.692f8974d274@nixpkgs.nixlore.dev>
In-Reply-To: <142042@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042/commits/692f8974d2745673857d943a2cd50b9e27c17514
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/signal-desktop/default.nix          | 7 +++++++
 pkgs/top-level/all-packages.nix                            | 4 ++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 7be5d62312de..79e95c6e6da9 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -10,6 +10,7 @@
 , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
 # For a full list of available languages:
 # $ cat pkgs/development/libraries/hunspell/dictionaries.nix | grep "dictFileName =" | awk '{ print $3 }'
+, useWayland ? false
 }:
 
 let
@@ -21,6 +22,11 @@ let
     in lib.optionalString (spellcheckerLanguage != null) ''
       --set HUNSPELL_DICTIONARIES "${hunspellDicts.${hunspellDict}}/share/hunspell" \
       --set LC_MESSAGES "${spellcheckerLanguage}"'');
+
+  waylandWrapperArgs = (with lib;
+    lib.optionalString useWayland ''
+      --add-flags " --enable-features=UseOzonePlatform --ozone-platform=wayland"
+  '');
 in stdenv.mkDerivation rec {
   pname = "signal-desktop";
   version = "5.20.0"; # Please backport all updates to the stable channel.
@@ -125,6 +131,7 @@ in stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ] }"
       --prefix LD_PRELOAD : "$SQLCIPHER_LIB"
       ${customLanguageWrapperArgs}
+      ${waylandWrapperArgs}
     )
 
     # Fix the desktop link
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e32568306c09..9aac116b0f4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9242,6 +9242,10 @@ with pkgs;
 
   signal-desktop = callPackage ../applications/networking/instant-messengers/signal-desktop { };
 
+  signal-desktop-wayland = signal-desktop.override {
+    useWayland = true;
+  };
+
   slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
 
   signify = callPackage ../tools/security/signify { };
