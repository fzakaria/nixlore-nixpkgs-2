From: "gfrascadorio" <gfrascadorio@sharklasers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] grub: latest gnulib requires autoconf 2.64
Date: Sun, 11 Jul 2021 02:02:06 +0000
Message-ID: <129904.patch.7128fc621d90@nixpkgs.nixlore.dev>
In-Reply-To: <129904@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904/commits/7128fc621d900ee0bd24137a6cf6f948c283e785
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 6d747bf8c6e7..2371bdb0e055 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation {
   ++ map fetchurl (import ./grub1.patches.nix)
   ;
 
+  preConfigure = ''
+    substituteInPlace ./configure.ac --replace 'AC_PREREQ(2.61)' 'AC_PREREQ(2.64)'
+  '';
+
   # autoreconfHook required for the splashimage patch.
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ texinfo ];
