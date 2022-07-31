From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane-backends: fix riscv compilation
Date: Sun, 31 Jul 2022 20:51:37 +0000
Message-ID: <184335.patch.0cbbbf7016e1@nixpkgs.nixlore.dev>
In-Reply-To: <184335@nixpkgs.nixlore.dev>
References: <184335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184335/commits/0cbbbf7016e1863846cbda4c2510e0accb82e042
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/backends/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 8c45f3a62ff3..3d9b6b903515 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation {
   pname = "sane-backends";
   version = "1.0.32";
 
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isRiscV "-DHAVE_MMAP=0";
+
   src = fetchurl {
     # raw checkouts of the repo do not work because, the configure script is
     # only functional in manually uploaded release tarballs.
