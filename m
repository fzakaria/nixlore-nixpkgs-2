From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix line endings (windows moment)
Date: Tue, 07 Mar 2023 00:22:30 +0000
Message-ID: <219905.patch.d3e607ebce1b@nixpkgs.nixlore.dev>
In-Reply-To: <219905@nixpkgs.nixlore.dev>
References: <219905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219905/commits/d3e607ebce1b5a1cd969271f453187147e92446b
X-GitHub-Login: rwf93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/masscan/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index 3d80317d2abe..9c40692f4a1a 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -1,11 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, makeWrapper
-, libpcap
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  libpcap,
 }:
-
 stdenv.mkDerivation rec {
   pname = "masscan";
   version = "144c527ed55275ee9fbb80bb14fbb5e3fcff3b7e";
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "-pm755" "-pDm755"
   '';
 
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
+  nativeBuildInputs = [makeWrapper installShellFiles];
 
   makeFlags = [
     "PREFIX=$(out)"
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/robertdavidgraham/masscan/releases/tag/${version}";
     license = licenses.agpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ rnhmjoj ];
+    maintainers = with maintainers; [rnhmjoj];
   };
-}
\ No newline at end of file
+}
