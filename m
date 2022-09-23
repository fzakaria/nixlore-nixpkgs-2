From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] libtiff: add patch for CVE-2022-2953
Date: Fri, 23 Sep 2022 05:45:41 +0000
Message-ID: <192564.patch.92faab7ce91e@nixpkgs.nixlore.dev>
In-Reply-To: <192564@nixpkgs.nixlore.dev>
References: <192564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192564/commits/92faab7ce91efdb091cba9ba5448a218a1ae39d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some manual adjustement required, hence not pulling from upstream
---
 .../libtiff/4.3.0-CVE-2022-2953.patch         | 45 +++++++++++++++++++
 .../development/libraries/libtiff/default.nix |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/libtiff/4.3.0-CVE-2022-2953.patch

diff --git a/pkgs/development/libraries/libtiff/4.3.0-CVE-2022-2953.patch b/pkgs/development/libraries/libtiff/4.3.0-CVE-2022-2953.patch
new file mode 100644
index 000000000000..a74df353b45d
--- /dev/null
+++ b/pkgs/development/libraries/libtiff/4.3.0-CVE-2022-2953.patch
@@ -0,0 +1,45 @@
+tiffcrop:  -S option mutually exclusive
+
+based on upstream 48d6ece8389b01129e7d357f0985c8f938ce3da3
+
+diff --git a/tools/tiffcrop.c b/tools/tiffcrop.c
+index f999628f..e14c94bc 100644
+--- a/tools/tiffcrop.c
++++ b/tools/tiffcrop.c
+@@ -103,6 +103,9 @@
+  *                selects which functions dump data, with higher numbers selecting
+  *                lower level, scanline level routines. Debug reports a limited set
+  *                of messages to monitor progress without enabling dump logs.
++ * 
++ * Note:    The (-X|-Y), -Z, -z and -S options are mutually exclusive.
++ *          In no case should the options be applied to a given selection successively.
+  */
+ 
+ static   char tiffcrop_version_id[] = "2.4.1";
+@@ -774,6 +777,9 @@ static const char usage_info[] =
+ "             The four debug/dump options are independent, though it makes little sense to\n"
+ "             specify a dump file without specifying a detail level.\n"
+ "\n"
++"Note:        The (-X|-Y), -Z, -z and -S options are mutually exclusive.\n"
++"             In no case should the options be applied to a given selection successively.\n"
++"\n"
+ ;
+ 
+ /* This function could be modified to pass starting sample offset 
+@@ -2123,6 +2129,16 @@ void  process_command_opts (int argc, char *argv[], char *mp, char *mode, uint32
+ 		/*NOTREACHED*/
+       }
+     }
++    /*-- Check for not allowed combinations (e.g. -X, -Y and -Z, -z and -S are mutually exclusive) --*/
++    char XY, Z, R, S;
++    XY = ((crop_data->crop_mode & CROP_WIDTH) || (crop_data->crop_mode & CROP_LENGTH)) ? 1 : 0;
++    Z = (crop_data->crop_mode & CROP_ZONES) ? 1 : 0;
++    R = (crop_data->crop_mode & CROP_REGIONS) ? 1 : 0;
++    S = (page->mode & PAGE_MODE_ROWSCOLS) ? 1 : 0;
++    if (XY + Z + R + S > 1) {
++        TIFFError("tiffcrop input error", "The crop options(-X|-Y), -Z, -z and -S are mutually exclusive.->Exit");
++        exit(EXIT_FAILURE);
++    }
+   }  /* end process_command_opts */
+ 
+ /* Start a new output file if one has not been previously opened or
diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 735845e28a17..fa1eeae2ade9 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.com/libtiff/libtiff/-/commit/d46af879bc4e789f95a7828fa566f61700954393.patch";
       sha256 = "sha256-LUzcYU6Tfn+5cJBh0IMaVVCzcuEIF+HJ3ic9Ng7FrK4=";
     })
+    ./4.3.0-CVE-2022-2953.patch
   ];
 
   postPatch = ''
