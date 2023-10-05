From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.atlas: fix building against nim2
Date: Thu, 05 Oct 2023 11:12:45 +0000
Message-ID: <259163.patch.d5ce103996b6@nixpkgs.nixlore.dev>
In-Reply-To: <259163@nixpkgs.nixlore.dev>
References: <259163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259163/commits/d5ce103996b642277665ac912da28f9f7f428f33
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/atlas/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/nim-packages/atlas/default.nix b/pkgs/development/nim-packages/atlas/default.nix
index aae8d6a16244..b1c22e776ab5 100644
--- a/pkgs/development/nim-packages/atlas/default.nix
+++ b/pkgs/development/nim-packages/atlas/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildNimPackage, fetchFromGitHub }:
+{ lib, buildNimPackage, fetchFromGitHub, openssl }:
 
 buildNimPackage (final: prev: {
   pname = "atlas";
@@ -10,6 +10,7 @@ buildNimPackage (final: prev: {
     rev = "ab22f997c22a644924c1a9b920f8ce207da9b77f";
     hash = "sha256-TsZ8TriVuKEY9/mV6KR89eFOgYrgTqXmyv/vKu362GU=";
   };
+  buildInputs = [ openssl ];
   prePatch = ''
     rm config.nims
   ''; # never trust a .nims file
