From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat-bootstrap: add meta.sourceProvenance
Date: Fri, 14 Apr 2023 18:30:14 +0000
Message-ID: <226180.patch.614ff9c58337@nixpkgs.nixlore.dev>
In-Reply-To: <226180@nixpkgs.nixlore.dev>
References: <226180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226180/commits/614ff9c583370b6c7f8facd1a928f59c86fd6362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package downloads binaries for bootstrapping; it should be marked as such.
---
 pkgs/development/compilers/gnat-bootstrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index bd7bdfd10239..82785bb90a4a 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -140,5 +140,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ ethindp ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
