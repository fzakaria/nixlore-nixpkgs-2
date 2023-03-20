From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xrootd: use fixed-point style mkDerivation
Date: Mon, 20 Mar 2023 21:20:18 +0000
Message-ID: <222252.patch.9471e692403a@nixpkgs.nixlore.dev>
In-Reply-To: <222252@nixpkgs.nixlore.dev>
References: <222252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222252/commits/9471e692403aa4a27baf815f5f97e8564ffb85b3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make passthru.tests follow finalPackage
---
 pkgs/tools/networking/xrootd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
index 69313eabb8bf..8f16a14e501e 100644
--- a/pkgs/tools/networking/xrootd/default.nix
+++ b/pkgs/tools/networking/xrootd/default.nix
@@ -22,14 +22,14 @@
 , externalEtc ? "/etc"
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xrootd";
   version = "5.5.2";
 
   src = fetchFromGitHub {
     owner = "xrootd";
     repo = "xrootd";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-2zVCOcjL8TUbo38Dx7W8431ziouzuAdCfogsIMSOOmQ=";
   };
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "out" "dev" "man" ];
 
   passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    test-runner = callPackage ./test-runner.nix { };
+    test-runner = callPackage ./test-runner.nix { xrootd = finalAttrs.finalPackage; };
   };
 
   nativeBuildInputs = [
@@ -100,4 +100,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ ShamrockLee ];
   };
-}
+})
