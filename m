From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cataclysm-dda-git: fix macosx build
Date: Wed, 09 Aug 2023 17:33:22 +0000
Message-ID: <248163.patch.24535570a3ca@nixpkgs.nixlore.dev>
In-Reply-To: <248163@nixpkgs.nixlore.dev>
References: <248163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248163/commits/24535570a3caeb42eedd011b19924fb13cbdb9f2
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/git.nix                  |  1 +
 pkgs/games/cataclysm-dda/macosx-ghc-fix-git.patch | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/games/cataclysm-dda/macosx-ghc-fix-git.patch

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 6d3e4bfbdd03..1c384eb6639b 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -25,6 +25,7 @@ let
     patches = [
       # Unconditionally look for translation files in $out/share/locale
       ./locale-path-git.patch
+      ./macosx-ghc-fix-git.patch
     ];
 
     makeFlags = common.makeFlags ++ [
diff --git a/pkgs/games/cataclysm-dda/macosx-ghc-fix-git.patch b/pkgs/games/cataclysm-dda/macosx-ghc-fix-git.patch
new file mode 100644
index 000000000000..b68b58ef16aa
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/macosx-ghc-fix-git.patch
@@ -0,0 +1,11 @@
+--- a/src/third-party/ghc/filesystem.hpp
++++ b/src/third-party/ghc/filesystem.hpp
+@@ -4489,7 +4489,7 @@
+     }
+ #elif defined(GHC_OS_MACOS)
+ #ifdef __MAC_OS_X_VERSION_MIN_REQUIRED
+-#if __MAC_OS_X_VERSION_MIN_REQUIRED < 101300
++#if __MAC_OS_X_VERSION_MIN_REQUIRED < 101400
+     struct ::stat fs;
+     if (::stat(p.c_str(), &fs) == 0) {
+         struct ::timeval tv[2];
