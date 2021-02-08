From: "Kira Bruneau" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libthai: fix cross compilation
Date: Mon, 08 Feb 2021 02:11:18 +0000
Message-ID: <112357.patch.c8d50207dd59@nixpkgs.nixlore.dev>
In-Reply-To: <112357@nixpkgs.nixlore.dev>
References: <112357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112357/commits/c8d50207dd5945f9e6a250b7985655a24d2de24f
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libthai uses trietool from libdatrie as a native build tool
---
 pkgs/development/libraries/libthai/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libthai/default.nix b/pkgs/development/libraries/libthai/default.nix
index ad00906bb8cc..8b1f1b7c00a8 100644
--- a/pkgs/development/libraries/libthai/default.nix
+++ b/pkgs/development/libraries/libthai/default.nix
@@ -9,7 +9,9 @@ stdenv.mkDerivation rec {
     sha256 = "04g93bgxrcnay9fglpq2lj9nr7x1xh06i60m7haip8as9dxs3q7z";
   };
 
-  nativeBuildInputs = [ installShellFiles pkg-config ];
+  strictDeps = true;
+
+  nativeBuildInputs = [ installShellFiles libdatrie pkg-config ];
 
   buildInputs = [ libdatrie ];
 
