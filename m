From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.caqti-type-calendar: fix evaluaton error for OCaml < 4.04
Date: Sat, 06 Mar 2021 11:35:33 +0000
Message-ID: <115246.patch.d850cf5fc347@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246/commits/d850cf5fc347fd5df6a82e14a6bc6fc9bcf0e683
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

caqti doesn't evaluate for OCaml < 4.04, so we need to make sure caqti
figures out on its own that it isn't available before it tries to
inherit attributes from caqti, as ofborg apparently doesn't like that.

Thanks to laziness we _can_ inherit minimumOCamlVersion which makes this
quite simple.
---
 pkgs/development/ocaml-modules/caqti/type-calendar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/caqti/type-calendar.nix b/pkgs/development/ocaml-modules/caqti/type-calendar.nix
index d2050e2cf474..336af15e1841 100644
--- a/pkgs/development/ocaml-modules/caqti/type-calendar.nix
+++ b/pkgs/development/ocaml-modules/caqti/type-calendar.nix
@@ -4,7 +4,7 @@ buildDunePackage {
   pname = "caqti-type-calendar";
   version = "1.2.0";
   useDune2 = true;
-  inherit (caqti) src;
+  inherit (caqti) minimumOCamlVersion src;
 
   propagatedBuildInputs = [ calendar caqti ];
 
