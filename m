From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] signalbackup-tools: unbreak on Darwin systems
Date: Fri, 03 Mar 2023 23:56:21 +0000
Message-ID: <219431.patch.b7391c695b8c@nixpkgs.nixlore.dev>
In-Reply-To: <219431@nixpkgs.nixlore.dev>
References: <219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219431/commits/b7391c695b8c29e046445cc1953c7380ae36eb66
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signalbackup-tools/default.nix                  |  9 ++++++---
 .../fix-build-darwin-clang14.patch                  | 13 +++++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch

diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
index c3b9caf9ab4b..643bc76c332d 100644
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, openssl, sqlite }:
+{ lib, stdenv, clang14Stdenv, fetchFromGitHub, openssl, sqlite }:
 
-stdenv.mkDerivation rec {
+(if stdenv.isDarwin then clang14Stdenv else stdenv).mkDerivation rec {
   pname = "signalbackup-tools";
   version = "20230223-1";
 
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-tBjMg+aYXmIhS2tw+D5NkBieWKiWwEVBWs6LA3rFaQQ=";
   };
 
+  patches = [
+    ./fix-build-darwin-clang14.patch
+  ];
+
   postPatch = ''
     patchShebangs BUILDSCRIPT_MULTIPROC.bash44
   '';
@@ -36,6 +40,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = [ maintainers.malo ];
     platforms = platforms.all;
-    broken = stdenv.isDarwin;
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch b/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch
new file mode 100644
index 000000000000..564d91fe97a7
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch
@@ -0,0 +1,13 @@
+diff --git a/signalbackup/signalbackup.h b/signalbackup/signalbackup.h
+index e9fc3fb..a620571 100644
+--- a/signalbackup/signalbackup.h
++++ b/signalbackup/signalbackup.h
+@@ -148,7 +148,7 @@ class SignalBackup
+     std::string pre;
+     std::string replacement;
+     std::string post;
+-    bool operator<(Range const &other)
++    bool operator<(Range const &other) const
+     {
+       return (start < other.start) ||
+         (start == other.start && start + length < other.start + other.length) ||
