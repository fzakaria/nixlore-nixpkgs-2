From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cassandra: Remove version assertion
Date: Wed, 09 Dec 2020 19:36:11 +0000
Message-ID: <106477.patch.eb6b46c0e06f@nixpkgs.nixlore.dev>
In-Reply-To: <106477@nixpkgs.nixlore.dev>
References: <106477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106477/commits/eb6b46c0e06f9492ba64f5f7db87aa80312856d3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.09 does not support passthru on tests.
---
 pkgs/servers/nosql/cassandra/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index fc8bdf26e907..5968e9611a54 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -92,9 +92,7 @@ stdenv.mkDerivation rec {
       let
         test = nixosTests."cassandra_${generation}";
       in {
-        nixos =
-          assert test.testPackage.version == version;
-          test;
+        nixos = test;
       };
   };
 
