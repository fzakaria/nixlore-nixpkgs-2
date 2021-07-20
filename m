From: "David R Connell" <davidconnell12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neo4j: apply suggestions to conform with nixpkgs-hammering
Date: Tue, 20 Jul 2021 20:05:43 +0000
Message-ID: <130857.patch.8a53a69e5770@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857/commits/8a53a69e57709547f8d37f3c0bb5014430d6bc95
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index f2aca2c0231c..173d22c0a7d6 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/share/neo4j"
     cp -R * "$out/share/neo4j"
 
@@ -32,12 +34,14 @@ stdenv.mkDerivation rec {
             --prefix PATH : "${lib.makeBinPath [ jre which gawk ]}:$out/share/neo4j/bin/" \
             --set JAVA_HOME "${jre}"
     done
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "A highly scalable, robust (fully ACID) native graph database";
     homepage = "http://www.neo4j.org/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
 
     maintainers = [ maintainers.offline ];
     platforms = lib.platforms.unix;
