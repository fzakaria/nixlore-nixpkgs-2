From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xrootd: provide fuse support (xrootdfs) for Darwin
Date: Tue, 20 Dec 2022 06:41:36 +0000
Message-ID: <206969.patch.a5b4e5b9d64c@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969/commits/a5b4e5b9d64c577853487fa6dbf8f93c2a4cd0bf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xrootd/default.nix | 2 +-
 pkgs/top-level/all-packages.nix          | 7 ++++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
index 93683bc6f7fa..c6df60f2ee0f 100644
--- a/pkgs/tools/networking/xrootd/default.nix
+++ b/pkgs/tools/networking/xrootd/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
+    fuse
     libkrb5
     libuuid
     libxcrypt
@@ -56,7 +57,6 @@ stdenv.mkDerivation rec {
     zlib
   ]
   ++ lib.optionals stdenv.isLinux [
-    fuse
     systemd
     voms
   ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46face91cab1..70363e3afc8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1514,7 +1514,12 @@ with pkgs;
 
   xpaste = callPackage ../tools/text/xpaste { };
 
-  xrootd = callPackage ../tools/networking/xrootd { };
+  xrootd = callPackage ../tools/networking/xrootd {
+    fuse =
+      if hostPlatform.isDarwin then osxfuse
+      else if hostPlatform.isLinux then fuse
+      else null;
+  };
 
   xtrt = callPackage ../tools/archivers/xtrt { };
 
