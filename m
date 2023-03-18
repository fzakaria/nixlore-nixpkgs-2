From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: don't embed timestamps into PE files to improve determinism
Date: Sat, 18 Mar 2023 23:00:12 +0000
Message-ID: <221913.patch.b4db5d77df4c@nixpkgs.nixlore.dev>
In-Reply-To: <221913@nixpkgs.nixlore.dev>
References: <221913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221913/commits/b4db5d77df4cc379ab77195264728a84db120d02
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../binutils/PE-dont-embed-timestamps.patch   | 26 +++++++++++++++++++
 .../tools/misc/binutils/default.nix           |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/misc/binutils/PE-dont-embed-timestamps.patch

diff --git a/pkgs/development/tools/misc/binutils/PE-dont-embed-timestamps.patch b/pkgs/development/tools/misc/binutils/PE-dont-embed-timestamps.patch
new file mode 100644
index 000000000000..39320cd1e371
--- /dev/null
+++ b/pkgs/development/tools/misc/binutils/PE-dont-embed-timestamps.patch
@@ -0,0 +1,26 @@
+pe: don't embed current timestampl into PE files by default
+
+Make builds more deterministic by default: use --no-insert-timestamp.
+--- a/ld/emultempl/pe.em
++++ b/ld/emultempl/pe.em
+@@ -159,7 +159,7 @@ static int support_old_code = 0;
+ static char * thumb_entry_symbol = NULL;
+ static lang_assignment_statement_type *image_base_statement = 0;
+ static unsigned short pe_dll_characteristics = DEFAULT_DLL_CHARACTERISTICS;
+-static bool insert_timestamp = true;
++static bool insert_timestamp = false;
+ static const char *emit_build_id;
+ #ifdef PDB_H
+ static int pdb;
+--- a/ld/emultempl/pep.em
++++ b/ld/emultempl/pep.em
+@@ -180,7 +180,7 @@ static flagword real_flags = IMAGE_FILE_LARGE_ADDRESS_AWARE;
+ static int support_old_code = 0;
+ static lang_assignment_statement_type *image_base_statement = 0;
+ static unsigned short pe_dll_characteristics = DEFAULT_DLL_CHARACTERISTICS;
+-static bool insert_timestamp = true;
++static bool insert_timestamp = false;
+ static const char *emit_build_id;
+ #ifdef PDB_H
+ static int pdb;
+
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 10a0281b075c..089043768a54 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -88,6 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
     # not need to know binutils' BINDIR at all. It's an absolute path
     # where libraries are stored.
     ./plugins-no-BINDIR.patch
+
+    # Disable current timestamp embedding into PE files. Improve output
+    # file determinism: https://github.com/NixOS/nixpkgs/issues/221419
+    ./PE-dont-embed-timestamps.patch
   ]
   ++ lib.optional targetPlatform.isiOS ./support-ios.patch
   # Adds AVR-specific options to "size" for compatibility with Atmel's downstream distribution
