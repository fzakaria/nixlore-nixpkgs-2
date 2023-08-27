From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] {mozc,fcitx5-mozc}: use explicit bazel version
Date: Sun, 27 Aug 2023 03:32:40 +0000
Message-ID: <251706.patch.249a84f4ae6f@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/249a84f4ae6f5876be915cef18b8ae661a3f8ac9
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix    | 4 ++--
 pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index e2e11946404a1..6d563d0118b33 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -1,4 +1,4 @@
-{ bazel
+{ bazel_6
 , buildBazelPackage
 , fetchFromGitHub
 , fetchurl
@@ -138,7 +138,7 @@ buildBazelPackage {
   env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
   env.LC_ALL = "en_US.UTF-8";
 
-  inherit bazel;
+  bazel = bazel_6;
   removeRulesCC = false;
   dontAddBazelOpts = true;
 
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
index 1425c3279a125..47e672862cd4d 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
@@ -1,4 +1,4 @@
-{ bazel
+{ bazel_6
 , buildBazelPackage
 , fcitx5
 , fetchFromGitHub
@@ -41,7 +41,7 @@ buildBazelPackage {
     sed -i -e 's|^\(LINUX_MOZC_SERVER_DIR = \).\+|\1"${mozc}/lib/mozc"|' config.bzl
   '';
 
-  inherit bazel;
+  bazel = bazel_6;
   removeRulesCC = false;
   dontAddBazelOpts = true;
 
