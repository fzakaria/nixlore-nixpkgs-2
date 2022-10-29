From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arangodb_3_3: drop
Date: Sat, 29 Oct 2022 22:47:23 +0000
Message-ID: <198549.patch.bf57cc767359@nixpkgs.nixlore.dev>
In-Reply-To: <198549@nixpkgs.nixlore.dev>
References: <198549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198549/commits/bf57cc767359b961f6e702e306dd90c39308d9de
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ArangoDB 3.3 is broken and no more supported upstream.
3.4 and 3.5 are not supported anymore but at least they build.
Upgrading to 3.10 seems to require some additional work.
---
 pkgs/servers/nosql/arangodb/default.nix | 5 +----
 pkgs/top-level/aliases.nix              | 1 +
 pkgs/top-level/all-packages.nix         | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index d9f1892beca9..3fc601a233ef 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -50,13 +50,10 @@ let
       license = licenses.asl20;
       platforms = platforms.linux;
       maintainers = [ maintainers.flosse ];
+      
     };
   };
 in {
-  arangodb_3_3 = common {
-    version = "3.3.24";
-    sha256 = "18175789j4y586qvpcsaqxmw7d6vc3s29qm1fja5c7wzimx6ilyp";
-  };
   arangodb_3_4 = common {
     version = "3.4.8";
     sha256 = "0vm94lf1i1vvs04vy68bkkv9q43rsaf1y3kfs6s3jcrs3ay0h0jn";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f892c5de4af0..e14125a60415 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -83,6 +83,7 @@ mapAliases ({
   antimicro = throw "antimicro has been removed as it was broken, see antimicrox instead"; # Added 2020-08-06
   antimicroX = antimicrox; # Added 2021-10-31
   apple-music-electron = throw "'apple-music-electron' is end of life and has been removed, you can use 'cider' instead"; # Added 2022-10-02
+  arangodb_3_3 = throw "arangodb_3_3 has been removed as it was broken and not supported upstream since 2020-02-29"; # Added 2022-10-30
   ardour_5 = throw "ardour_5 has been removed. see https://github.com/NixOS/nixpkgs/issues/139549"; # Added 2021-09-28
   arduino_core = throw "'arduino_core' has been renamed to/replaced by 'arduino-core'"; # Converted to throw 2022-02-22
   arora = throw "arora has been removed"; # Added 2020-09-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f923ae0d2456..580436e2e4c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2088,7 +2088,7 @@ with pkgs;
 
   inherit (callPackages ../servers/nosql/arangodb {
     stdenv = gcc8Stdenv;
-  }) arangodb_3_3 arangodb_3_4 arangodb_3_5;
+  }) arangodb_3_4 arangodb_3_5;
   arangodb = arangodb_3_4;
 
   # arcanist currently crashes with some workflows on php8.1, use 8.0
