From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/boost/generic.nix
Date: Wed, 23 Mar 2022 02:56:37 +0000
Message-ID: <165358.patch.2ba605d00d69@nixpkgs.nixlore.dev>
In-Reply-To: <165358@nixpkgs.nixlore.dev>
References: <165358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165358/commits/2ba605d00d691e4f7e8673a5f1f08b802f0cd5c4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45adfd577c2fd36e0723968e9e9a448326f2698a)
---
 pkgs/development/libraries/boost/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 58d6e11aaf19..7439c208b3c6 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -129,10 +129,10 @@ stdenv.mkDerivation {
   # Fix compiler warning with GCC >= 8; TODO: patch may apply to older versions
   ++ optional (versionAtLeast version "1.65" && versionOlder version "1.67")
     (fetchpatch {
-    url = "https://github.com/boostorg/mpl/commit/f48fd09d021db9a28bd7b8452c175897e1af4485.patch";
-    sha256 = "15d2a636hhsb1xdyp44x25dyqfcaws997vnp9kl1mhzvxjzz7hb0";
-    stripLen = 1;
-  })
+      url = "https://github.com/boostorg/mpl/commit/f48fd09d021db9a28bd7b8452c175897e1af4485.patch";
+      sha256 = "15d2a636hhsb1xdyp44x25dyqfcaws997vnp9kl1mhzvxjzz7hb0";
+      stripLen = 1;
+    })
   ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
   ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
 
