From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte: fix build on darwin
Date: Sat, 11 Jul 2020 03:35:28 +0000
Message-ID: <92907.patch.eb48146a6273@nixpkgs.nixlore.dev>
In-Reply-To: <92907@nixpkgs.nixlore.dev>
References: <92907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92907/commits/eb48146a62731771f49e0690b0844fc194e3bd70
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 811921df3e7c..477eee51d7f4 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -20,6 +20,7 @@
 , zlib
 , icu
 , systemd
+, libcxx
 }:
 
 stdenv.mkDerivation rec {
@@ -54,8 +55,11 @@ stdenv.mkDerivation rec {
     pcre2
     zlib
     icu
-    systemd
-  ];
+  ] ++ lib.optionals stdenv.isLinux [ systemd ];
+
+  mesonFlags = lib.optionals stdenv.cc.isClang [ "-D_b_symbolic_functions=false" ];
+
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
 
   propagatedBuildInputs = [
     # Required by vte-2.91.pc.
