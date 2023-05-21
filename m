From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsMusl.intel-gpu-tools: fix build
Date: Sun, 21 May 2023 12:22:51 +0000
Message-ID: <233223.patch.a6f9f01b6e1b@nixpkgs.nixlore.dev>
In-Reply-To: <233223@nixpkgs.nixlore.dev>
References: <233223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233223/commits/a6f9f01b6e1b7db4733c6d18476eb78aed87dbce
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/intel-gpu-tools/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/misc/intel-gpu-tools/default.nix b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
index c435049ca6f7..c82ea9f9aaf4 100644
--- a/pkgs/development/tools/misc/intel-gpu-tools/default.nix
+++ b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 
 # build time
 , bison
@@ -52,6 +53,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-7Z9Y7uUjtjdQbB+xV/fvO18xB18VV7fBZqw1fI7U0jQ=";
   };
 
+  patches = [
+    # fixes pkgsMusl.intel-gpu-tools
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/void-linux/void-packages/111918317d06598fe1459dbe139923404f3f4b9d/srcpkgs/igt-gpu-tools/patches/musl.patch";
+      hash = "sha256-cvtwZg7js7O/Ww7puBTfVzLRji2bHTyV91+PvpH8qrg=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     docbook_xsl
