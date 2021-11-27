From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] gnushogi: fix build
Date: Sat, 27 Nov 2021 02:37:52 +0000
Message-ID: <147559.patch.62df627f4c73@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559/commits/62df627f4c7385232c694310110d3287e2350ee9
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, mark as broken as darwin due to unsupported linker flags

(cherry picked from commit 410aa6fbc28bbbd3d798595848d91e55eea1b13d)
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
