From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnushogi: fix build
Date: Wed, 24 May 2023 05:00:58 +0000
Message-ID: <233736.patch.410aa6fbc28b@nixpkgs.nixlore.dev>
In-Reply-To: <233736@nixpkgs.nixlore.dev>
References: <233736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233736/commits/410aa6fbc28bbbd3d798595848d91e55eea1b13d
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, mark as broken as darwin due to unsupported linker flags
---
 pkgs/games/gnushogi/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/games/gnushogi/default.nix b/pkgs/games/gnushogi/default.nix
index ef1950aaf40f..ee23585cf645 100644
--- a/pkgs/games/gnushogi/default.nix
+++ b/pkgs/games/gnushogi/default.nix
@@ -10,11 +10,19 @@ stdenv.mkDerivation rec {
     sha256 = "0a9bsl2nbnb138lq0h14jfc5xvz7hpb2bcsj4mjn6g1hcsl4ik0y";
   };
 
+  env.LDFLAGS = lib.optionalString (!stdenv.isDarwin) "-Wl,-z,muldefs";
+
+  # Makefile ignores errors, so the build may silently succeed erroneously
+  postBuild = ''
+    test -e gnushogi/gnushogi || { echo "ERROR: no binary produced"; exit 1; }
+  '';
+
   meta = with lib; {
     description = "GNU implementation of Shogi, also known as Japanese Chess";
     homepage = "https://www.gnu.org/software/gnushogi/";
     license = licenses.gpl3;
     maintainers = [ maintainers.ciil ];
     platforms = platforms.unix;
+    broken = stdenv.isDarwin; # darwin does not support -z muldefs
   };
 }
