From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] signalbackup-tools: 20230223-1 -> 20230304-3
Date: Fri, 03 Mar 2023 23:56:22 +0000
Message-ID: <219431.patch.919dd0892c74@nixpkgs.nixlore.dev>
In-Reply-To: <219431@nixpkgs.nixlore.dev>
References: <219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219431/commits/919dd0892c74a6cbca47000182909766d8380385
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signalbackup-tools/default.nix                  |  8 ++------
 .../fix-build-darwin-clang14.patch                  | 13 -------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch

diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
index 643bc76c332d..3793b3a66868 100644
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
@@ -2,19 +2,15 @@
 
 (if stdenv.isDarwin then clang14Stdenv else stdenv).mkDerivation rec {
   pname = "signalbackup-tools";
-  version = "20230223-1";
+  version = "20230304-3";
 
   src = fetchFromGitHub {
     owner = "bepaald";
     repo = pname;
     rev = version;
-    hash = "sha256-tBjMg+aYXmIhS2tw+D5NkBieWKiWwEVBWs6LA3rFaQQ=";
+    hash = "sha256-y6ApImUkS25kUPih/hl1ngLAkeBAX+MhJ6XuiVU9aZQ=";
   };
 
-  patches = [
-    ./fix-build-darwin-clang14.patch
-  ];
-
   postPatch = ''
     patchShebangs BUILDSCRIPT_MULTIPROC.bash44
   '';
diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch b/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch
deleted file mode 100644
index 564d91fe97a7..000000000000
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/fix-build-darwin-clang14.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/signalbackup/signalbackup.h b/signalbackup/signalbackup.h
-index e9fc3fb..a620571 100644
---- a/signalbackup/signalbackup.h
-+++ b/signalbackup/signalbackup.h
-@@ -148,7 +148,7 @@ class SignalBackup
-     std::string pre;
-     std::string replacement;
-     std::string post;
--    bool operator<(Range const &other)
-+    bool operator<(Range const &other) const
-     {
-       return (start < other.start) ||
-         (start == other.start && start + length < other.start + other.length) ||
