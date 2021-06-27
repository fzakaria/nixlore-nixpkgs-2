From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] imapsync: add missing "procps" buildinput
Date: Sun, 27 Jun 2021 21:29:17 +0000
Message-ID: <128462.patch.aefc616b1577@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/aefc616b157795e7dfd9bb2c032dc76e126f7bf8
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silence this error during the build:
ps -ef gives INSTALL.d/prerequisites_imapsync: line 141: ps: command not found
---
 pkgs/tools/networking/imapsync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index a4ae61e6cabb..85b19dfd8217 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, makeWrapper, fetchFromGitHub, perl, openssl, perlPackages }:
+{lib, stdenv, makeWrapper, fetchFromGitHub, perl, openssl, perlPackages, procps }:
 
 stdenv.mkDerivation rec {
   pname = "imapsync";
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     DataUniqid JSONWebToken TestMockGuard LWP CryptOpenSSLRSA
     LWPProtocolHttps Readonly TestPod TestMockObject ParseRecDescent
     IOSocketInet6 NTLM
-  ];
+  ] ++ [ procps ];
 
   meta = with lib; {
     homepage = "https://imapsync.lamiral.info/";
