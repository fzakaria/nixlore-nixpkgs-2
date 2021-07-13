From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neo4j: Fix JAVA_HOME
Date: Tue, 13 Jul 2021 16:26:53 +0000
Message-ID: <130114.patch.63c241d6a7fd@nixpkgs.nixlore.dev>
In-Reply-To: <130114@nixpkgs.nixlore.dev>
References: <130114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130114/commits/63c241d6a7fd1dfd9d6951f41a7d6d9e97040608
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index d9c9ddf8752b..0ca16988c874 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
         makeWrapper "$out/share/neo4j/bin/$NEO4J_SCRIPT" \
             "$out/bin/$NEO4J_SCRIPT" \
             --prefix PATH : "${lib.makeBinPath [ jre8 which gawk ]}" \
-            --set JAVA_HOME "$jre8"
+            --set JAVA_HOME "${jre8}"
     done
   '';
 
