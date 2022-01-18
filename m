From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] h2: split out docs and skip src
Date: Tue, 18 Jan 2022 00:09:30 +0000
Message-ID: <155436.patch.463b70773507@nixpkgs.nixlore.dev>
In-Reply-To: <155436@nixpkgs.nixlore.dev>
References: <155436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155436/commits/463b7077350711c3437e031a96597ff305578364
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're nearly 4x bigger than the app itself...

$ du -chd0 result{,-doc}/
2.5M    result/
9.7M    result-doc/
---
 pkgs/servers/h2/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index 4ce51f1f9bbd..ee673b53aad5 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -1,14 +1,15 @@
 { lib, stdenv, fetchzip, jre, makeWrapper }:
 stdenv.mkDerivation rec {
   pname = "h2";
-
   version = "2.1.210";
 
   src = fetchzip {
-    url = "https://github.com/h2database/h2database/releases/download/version-2.1.210/h2-2022-01-17.zip";
+    url = "https://github.com/h2database/h2database/releases/download/version-${version}/h2-2022-01-17.zip";
     sha256 = "0zcjblhjj98dsj954ia3by9vx5w7mix1dzi85jnvp18kxmbldmf4";
   };
 
+  outputs = [ "out" "doc" ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase =
@@ -24,8 +25,9 @@ stdenv.mkDerivation rec {
         fi
       '';
     in ''
-      mkdir -p $out
-      cp -R * $out
+      mkdir -p $out $doc/share/doc/
+      cp -R bin $out/
+      cp -R docs $doc/share/doc/h2
 
       echo '${h2ToolScript}' > $out/bin/h2tool.sh
 
