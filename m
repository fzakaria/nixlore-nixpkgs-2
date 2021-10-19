From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: Fix python modules
Date: Tue, 19 Oct 2021 21:12:35 +0000
Message-ID: <142255.patch.4f16e1e400a9@nixpkgs.nixlore.dev>
In-Reply-To: <142255@nixpkgs.nixlore.dev>
References: <142255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142255/commits/4f16e1e400a93acccda9f49d933675831944490d
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/metasploit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 91b2bd60a318..3a818802700b 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , ruby
 , bundlerEnv
+, python3
 }:
 
 let
@@ -24,6 +25,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ (python3.withPackages (ps: [ ps.requests ])) ];
 
   dontPatchELF = true; # stay away from exploit executables
 
@@ -32,6 +34,8 @@ in stdenv.mkDerivation rec {
 
     cp -r * $out/share/msf
 
+    grep -rl "^#\!.*python2$" $out/share/msf | xargs -d '\n' rm
+
     (
       cd $out/share/msf/
       for i in msf*; do
