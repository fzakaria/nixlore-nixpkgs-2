From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wml: add -fcommon workaround
Date: Fri, 03 Jun 2022 06:59:28 +0000
Message-ID: <176064.patch.e14ad06f085f@nixpkgs.nixlore.dev>
In-Reply-To: <176064@nixpkgs.nixlore.dev>
References: <176064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176064/commits/e14ad06f085ff7144d6d055e605b6ba4b956340a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
gcc-10. Otherwise build fails as:

    ld: iselect_browse.o:(.bss+0x2020): multiple definition of `Line'; iselect_main.o:(.bss+0x100000): first defined here
---
 pkgs/development/web/wml/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/web/wml/default.nix b/pkgs/development/web/wml/default.nix
index a6ffe6e84e3f..ff3d20f16dab 100644
--- a/pkgs/development/web/wml/default.nix
+++ b/pkgs/development/web/wml/default.nix
@@ -28,6 +28,10 @@ perlPackages.buildPerlPackage {
 
   patches = [ ./redhat-with-thr.patch ./dynaloader.patch ./no_bitvector.patch ];
 
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: iselect_browse.o:(.bss+0x2020): multiple definition of `Line'; iselect_main.o:(.bss+0x100000): first defined here
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   hardeningDisable = [ "format" ];
 
   postPatch = ''
