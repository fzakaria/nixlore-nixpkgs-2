From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arduino-mk: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:36:17 +0000
Message-ID: <601787.patch.ea19b857b817@nixpkgs.nixlore.dev>
In-Reply-To: <601787@nixpkgs.nixlore.dev>
References: <601787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601787/commits/ea19b857b817ec77b3de6004f03a0758b66e7465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-mk/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ar/arduino-mk/package.nix b/pkgs/by-name/ar/arduino-mk/package.nix
index 255943ec7482..92a6864be079 100644
--- a/pkgs/by-name/ar/arduino-mk/package.nix
+++ b/pkgs/by-name/ar/arduino-mk/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python3Packages,
   installShellFiles,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,10 +18,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     python3Packages.wrapPython
     installShellFiles
   ];
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of tests/script/bootstrap.sh and tests/script/runtests.sh
+  ];
+
   propagatedBuildInputs = with python3Packages; [ pyserial ];
   installPhase = ''
     mkdir $out
