From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix line endings (windows moment)
Date: Tue, 07 Mar 2023 20:35:09 +0000
Message-ID: <220039.patch.51125ad515e8@nixpkgs.nixlore.dev>
In-Reply-To: <220039@nixpkgs.nixlore.dev>
References: <220039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220039/commits/51125ad515e85dd10bded921b40c89daafccce8c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3e607ebce1b5a1cd969271f453187147e92446b)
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
