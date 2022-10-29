From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arangodb_3_4, arangodb_3_5: mark vulnerable to CVE-2021-25938
Date: Sat, 29 Oct 2022 22:47:24 +0000
Message-ID: <198549.patch.4b9d1b984693@nixpkgs.nixlore.dev>
In-Reply-To: <198549@nixpkgs.nixlore.dev>
References: <198549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198549/commits/4b9d1b9846934b7bc8867c63491e46afa7d8d8e4
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 3fc601a233ef..f049a4a85aa2 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python2, perl, snappy, lzo, which, catch2, catch }:
 
 let
-  common = { version, sha256 }: stdenv.mkDerivation {
+  common = { version, sha256, knownVulnerabilities ? [] }: stdenv.mkDerivation {
     pname = "arangodb";
     inherit version;
 
@@ -50,16 +50,18 @@ let
       license = licenses.asl20;
       platforms = platforms.linux;
       maintainers = [ maintainers.flosse ];
-      
+      inherit knownVulnerabilities;
     };
   };
 in {
   arangodb_3_4 = common {
     version = "3.4.8";
     sha256 = "0vm94lf1i1vvs04vy68bkkv9q43rsaf1y3kfs6s3jcrs3ay0h0jn";
+    knownVulnerabilities = [ "CVE-2021-25938" "Upstream support ended on 2020-12-31" ];
   };
   arangodb_3_5 = common {
     version = "3.5.1";
     sha256 = "1jw3j7vaq3xgkxiqg0bafn4b2169jq7f3y0l7mrpnrpijn77rkrv";
+    knownVulnerabilities = [ "CVE-2021-25938" "Upstream support ended on 2020-06-21" ];
   };
 }
