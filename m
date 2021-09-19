From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "csdp: move gfortran to nativeBuildInputs"
Date: Sun, 19 Sep 2021 09:40:03 +0000
Message-ID: <138512.patch.b23afbb86657@nixpkgs.nixlore.dev>
In-Reply-To: <138512@nixpkgs.nixlore.dev>
References: <138512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138512/commits/b23afbb86657833f7027f6aed9aae5ea219346ae
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not using gfortran as a native binary; we are using its lib.

Fixes build on darwin.

This reverts commit eabbf45b60bd9b36b3cc87f97232f2aa83e97a56.
---
 pkgs/applications/science/math/csdp/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/csdp/default.nix b/pkgs/applications/science/math/csdp/default.nix
index d1bfc2c020a8..02c4c134f92e 100644
--- a/pkgs/applications/science/math/csdp/default.nix
+++ b/pkgs/applications/science/math/csdp/default.nix
@@ -8,9 +8,7 @@ stdenv.mkDerivation {
     sha256 = "1f9ql6cjy2gwiyc51ylfan24v1ca9sjajxkbhszlds1lqmma8n05";
   };
 
-  nativeBuildInputs = [ gfortran ];
-
-  buildInputs = [ blas lapack ];
+  buildInputs = [ blas gfortran.cc.lib lapack ];
 
   postPatch = ''
     substituteInPlace Makefile --replace /usr/local/bin $out/bin
