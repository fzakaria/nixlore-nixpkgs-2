From: "DarkLinkXXXX" <darklinkxxxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added macos support to fuseki-binary.nix
Date: Sun, 03 Sep 2023 04:53:25 +0000
Message-ID: <253046.patch.016fb9d8eca1@nixpkgs.nixlore.dev>
In-Reply-To: <253046@nixpkgs.nixlore.dev>
References: <253046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253046/commits/016fb9d8eca13d25110c6e6f3f5ee739c886d18f
X-GitHub-Login: DarkLinkXXXX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can run it with NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 without making any changes already, so why not…
---
 pkgs/servers/nosql/apache-jena/fuseki-binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix b/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
index ac82f7659d9cd..4e233341c1cd4 100644
--- a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
+++ b/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "SPARQL server";
     license = licenses.asl20;
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
+    platforms = platforms.linux, platforms.isDarwin;
     homepage = "https://jena.apache.org";
     downloadPage = "https://archive.apache.org/dist/jena/binaries/";
   };
