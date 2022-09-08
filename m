From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neil: 0.1.36 -> 0.1.45
Date: Thu, 08 Sep 2022 09:12:19 +0000
Message-ID: <190291.patch.f2ecd174d900@nixpkgs.nixlore.dev>
In-Reply-To: <190291@nixpkgs.nixlore.dev>
References: <190291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190291/commits/f2ecd174d9004f080537d878e4c3213e50c6dff7
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update and add jdk to runtime dependecies
---
 pkgs/development/tools/neil/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/neil/default.nix b/pkgs/development/tools/neil/default.nix
index 1f3495de3f0b..289e90aec31d 100644
--- a/pkgs/development/tools/neil/default.nix
+++ b/pkgs/development/tools/neil/default.nix
@@ -3,17 +3,18 @@
 , fetchFromGitHub
 , makeWrapper
 , babashka
+, jdk
 }:
 
 stdenv.mkDerivation rec {
   pname = "neil";
-  version = "0.1.36";
+  version = "0.1.45";
 
   src = fetchFromGitHub {
     owner = "babashka";
     repo = "neil";
     rev = "v${version}";
-    sha256 = "sha256-byBQLYwFSUQJioV2FccsFqXGMlESSA1kg8aBeSaWbwA=";
+    sha256 = "sha256-QEeJWR4aBx1DsXjlTanhDSQn91I9JzEitU+Az+wTVFY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -D neil $out/bin/neil
     wrapProgram $out/bin/neil \
-      --prefix PATH : "${lib.makeBinPath [ babashka ]}"
+      --prefix PATH : "${lib.makeBinPath [ babashka jdk ]}"
   '';
 
   meta = with lib; {
