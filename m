From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fix httpgd cairo dependency missing
Date: Mon, 01 Nov 2021 19:21:03 +0000
Message-ID: <144149.patch.e3a5f66a778a@nixpkgs.nixlore.dev>
In-Reply-To: <144149@nixpkgs.nixlore.dev>
References: <144149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144149/commits/e3a5f66a778a1ddb38c597daccbe8ea6b63ad32c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f713a4e5f9bf..7892cac49f23 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -422,6 +422,7 @@ let
     VariantAnnotation = with pkgs; [ zlib.dev curl.dev ];
     snpStats = [ pkgs.zlib.dev ];
     hdf5r = [ pkgs.hdf5.dev ];
+    httpgd = with pkgs; [ cairo.dev ];
   };
 
   packagesWithBuildInputs = {
