From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: add pkgsStatic.bash to passthru
Date: Sun, 12 Feb 2023 12:48:38 +0000
Message-ID: <215976.patch.d5e55b8df91e@nixpkgs.nixlore.dev>
In-Reply-To: <215976@nixpkgs.nixlore.dev>
References: <215976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215976/commits/d5e55b8df91e26d8e3407c4adcdc10c0425a27f2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to prevent regressions on updates
---
 pkgs/shells/bash/5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 7735243d3bab..1b787e56076b 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -12,6 +12,8 @@
 , withDocs ? false
 , texinfo
 , forFHSEnv ? false
+
+, pkgsStatic
 }:
 
 let
@@ -113,6 +115,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     shellPath = "/bin/bash";
+    tests.static = pkgsStatic.bash;
   };
 
   meta = with lib; {
