From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libpg_query: enable tests
Date: Wed, 22 Mar 2023 17:48:57 +0000
Message-ID: <222575.patch.f6957645b541@nixpkgs.nixlore.dev>
In-Reply-To: <222575@nixpkgs.nixlore.dev>
References: <222575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222575/commits/f6957645b54171ddbc400629490ba68dcb80acd4
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpg_query/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
index cf0fcc45475f..b34de1632925 100644
--- a/pkgs/development/libraries/libpg_query/default.nix
+++ b/pkgs/development/libraries/libpg_query/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
     install -Dm644 -t $out/lib libpg_query.dylib
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    make test
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/pganalyze/libpg_query";
     description = "C library for accessing the PostgreSQL parser outside of the server environment";
