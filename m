From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Use src.url
Date: Tue, 07 Feb 2023 17:08:13 +0000
Message-ID: <215158.patch.5a40aa9579a6@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/5a40aa9579a6803faad2aa1bdd06fd00c4048e40
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/build-vm.nix      | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
index 96aba42d3984..728e1429938b 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
@@ -20,6 +20,13 @@ let
   owner = "OpenSmalltalk";
   repo = "opensmalltalk-vm";
   version = "202206021410";
+  srcHash= "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = version;
+    hash = srcHash;
+  };
 in
 { platformDir, vmName, configureFlagsArray, configureFlags }:
 stdenv.mkDerivation {
@@ -28,16 +35,11 @@ stdenv.mkDerivation {
     in "opensmalltalk-vm-${platformDir}-${vmNameNoDots}";
   inherit version;
 
-  src = fetchFromGitHub {
-    inherit owner repo;
-    rev = version;
-    hash = "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
-  };
+  inherit src;
 
   postPatch =
     let
       inherit (builtins) substring;
-      url = "https://github.com/${owner}/${repo}.git";
       year = substring 0 4 version;
       month = substring 4 2 version;
       day = substring 6 2 version;
@@ -57,7 +59,7 @@ stdenv.mkDerivation {
       for vmVersionFile in $vmVersionFiles; do
         substituteInPlace "$vmVersionFile" \
           --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
-          --replace "\$URL\$" "\$URL: ${url} \$" \
+          --replace "\$URL\$" "\$URL: ${src.url} \$" \
           --replace "\$Rev\$" "\$Rev: ${version} \$" \
           --replace "\$CommitHash\$" "\$CommitHash: ${abbrevHash} \$"
       done
