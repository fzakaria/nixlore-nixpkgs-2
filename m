From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/35] minimal-bootstrap: makeDerivationWithMeta supports passthru
Date: Mon, 24 Apr 2023 05:08:11 +0000
Message-ID: <227914.patch.d59fb08f647a@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/d59fb08f647a80dd58c103f7870ecc2e0acefae6
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/utils.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
index 89b99977e42c..c2b0c753a93a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -17,15 +17,16 @@ in
 rec {
   derivationWithMeta = attrs:
     let
+      passthru = attrs.passthru or {};
       validity = checkMeta { inherit attrs; };
       inherit (validity) meta;
     in
     lib.extendDerivation
       validity.handled
-      { inherit meta; }
+      ({ inherit meta passthru; } // passthru)
       (derivation ({
         inherit (meta) name;
-      } // (builtins.removeAttrs attrs [ "meta" ])));
+      } // (builtins.removeAttrs attrs [ "meta" "passthru" ])));
 
   writeTextFile =
     { name # the name of the derivation
