From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mergerfs-tools: 20190411 -> 20210502
Date: Tue, 27 Jul 2021 01:54:43 +0000
Message-ID: <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
In-Reply-To: <131636@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636/commits/4b282cb759a4e6d500ecfb13b26a47a62d9bd2c6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mergerfs/tools.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
index 6e11c6513dad..6722f41d70ca 100644
--- a/pkgs/tools/filesystems/mergerfs/tools.nix
+++ b/pkgs/tools/filesystems/mergerfs/tools.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mergerfs-tools";
-  version = "20190411";
+  version = "20210502";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = pname;
-    rev = "6e41fc5848c7cc4408caea86f3991c8cc2ac85a1";
-    sha256 = "0izswg6bya13scvb37l3gkl7mvi8q7l11p4hp4phdlcwh9jvdzcj";
+    rev = "3b6fe008517aeda715c306eaf4914f6f537da88d";
+    sha256 = "sha256-TQGlvFBYoVO8Qa8rAfIbTgTIsW1I3MfYKT5uwkz175Y=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -20,11 +20,17 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
   ];
 
-  postInstall = with lib; ''
-    wrapProgram $out/bin/mergerfs.balance --prefix PATH : ${makeBinPath [ rsync ]}
-    wrapProgram $out/bin/mergerfs.dup --prefix PATH : ${makeBinPath [ rsync ]}
-    wrapProgram $out/bin/mergerfs.mktrash --prefix PATH : ${makeBinPath [ python3.pkgs.xattr ]}
-  '';
+  postInstall =
+    let
+      binPath = lib.makeBinPath [
+        rsync
+        python3.pkgs.xattr
+      ];
+    in ''
+      for program in $out/bin/mergerfs.*; do
+        wrapProgram "$program" --prefix PATH : ${binPath}
+      done
+    '';
 
   meta = with lib; {
     description = "Optional tools to help manage data in a mergerfs pool";
