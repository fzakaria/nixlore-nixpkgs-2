From: "Simon Pettersson" <simon.v.pettersson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomsg: buildInputs -> nativeBuildInputs
Date: Thu, 23 Jul 2020 07:11:19 +0000
Message-ID: <93691.patch.e570f573b9e3@nixpkgs.nixlore.dev>
In-Reply-To: <93691@nixpkgs.nixlore.dev>
References: <93691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93691/commits/e570f573b9e375367e52f2bf8fa1bef8c8b8276d
X-GitHub-Login: simonvpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nativeBuildInputs` instead of `buildInputs` for the cmake dependency since using `buildInputs` prevents the package from being cross compiled to arm.
---
 pkgs/development/libraries/nanomsg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nanomsg/default.nix b/pkgs/development/libraries/nanomsg/default.nix
index 7e96d60840d1..5772581d5ec1 100644
--- a/pkgs/development/libraries/nanomsg/default.nix
+++ b/pkgs/development/libraries/nanomsg/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "01ddfzjlkf2dgijrmm3j3j8irccsnbgfvjcnwslsfaxnrmrq5s64";
   };
 
-  buildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ];
 
   meta = with stdenv.lib; {
     description= "Socket library that provides several common communication patterns";
