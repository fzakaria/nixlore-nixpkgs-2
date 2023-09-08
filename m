From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] frida.frida-gum: init at 16.1.8
Date: Fri, 08 Sep 2023 14:24:16 +0000
Message-ID: <254047.patch.bd49e3bc88bd@nixpkgs.nixlore.dev>
In-Reply-To: <254047@nixpkgs.nixlore.dev>
References: <254047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254047/commits/bd49e3bc88bd92f9ebece90bd6d0ce80495d027b
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kind of a hot mess due to upstream using various variously
cursed forks of dependencies. This includes, incidentally, a fork of
capstone.

This is structured as a top level frida attribute because the frida
project includes a whole bunch of subprojects, which may actually be
useful to package. For now we are only bothering packaging frida-gum,
for a planned packaging of https://github.com/lf-/clipper.
---
 .../libraries/frida/capstone/default.nix      |  32 +++
 pkgs/development/libraries/frida/default.nix  |  16 ++
 .../frida/devkit-py-use-env-var-path.patch    |  29 +++
 ...1-use-libdwarf-0.0-libdwarf-20210528.patch |  25 +++
 .../frida-gum/0002-use-libdwarf-0.1.patch     | 158 ++++++++++++++
 .../frida-gum/0003-use-libdwarf-0.2.patch     |  57 +++++
 .../frida-gum/0004-use-libdwarf-0.3.patch     |  39 ++++
 .../0005-use-libdwarf-0.4-or-later.patch      |  56 +++++
 .../libraries/frida/frida-gum/default.nix     |  38 ++++
 .../libraries/frida/lib-wrapper.nix           | 106 ++++++++++
 .../development/libraries/frida/platforms.nix |  54 +++++
 .../libraries/frida/platforms/test.nix        |  26 +++
 pkgs/development/libraries/frida/update.py    | 198 ++++++++++++++++++
 .../development/libraries/frida/versions.json |   1 +
 pkgs/test/default.nix                         |   2 +
 pkgs/top-level/all-packages.nix               |   2 +
 16 files changed, 839 insertions(+)
 create mode 100644 pkgs/development/libraries/frida/capstone/default.nix
 create mode 100644 pkgs/development/libraries/frida/default.nix
 create mode 100644 pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/0001-use-libdwarf-0.0-libdwarf-20210528.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/0002-use-libdwarf-0.1.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/0003-use-libdwarf-0.2.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/0004-use-libdwarf-0.3.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/0005-use-libdwarf-0.4-or-later.patch
 create mode 100644 pkgs/development/libraries/frida/frida-gum/default.nix
 create mode 100644 pkgs/development/libraries/frida/lib-wrapper.nix
 create mode 100644 pkgs/development/libraries/frida/platforms.nix
 create mode 100644 pkgs/development/libraries/frida/platforms/test.nix
 create mode 100644 pkgs/development/libraries/frida/update.py
 create mode 100644 pkgs/development/libraries/frida/versions.json

diff --git a/pkgs/development/libraries/frida/capstone/default.nix b/pkgs/development/libraries/frida/capstone/default.nix
new file mode 100644
index 000000000000..1ddb5f718899
--- /dev/null
+++ b/pkgs/development/libraries/frida/capstone/default.nix
@@ -0,0 +1,32 @@
+{ srcs, stdenv, ninja, meson, fixDarwinDylibNames, fetchFromGitHub, lib }:
+stdenv.mkDerivation {
+  pname = "capstone-frida";
+  version = "5.0.0";
+  src = fetchFromGitHub srcs.capstone;
+
+  nativeBuildInputs = [
+    ninja
+    meson
+  ] ++ lib.optionals stdenv.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  mesonFlags = [
+    "-Darchs=all"
+    "-Duse_arch_registration=true"
+    "-Dx86_att_disable=true"
+    "-Dcli=disabled"
+  ];
+
+  dontUseCmakeConfigure = true;
+  doCheck = true;
+
+  meta = {
+    maintainers = with lib.maintainers; [ lf- ];
+    homepage = "https://github.com/frida/capstone";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    description = "Frida's forked version of the capstone disassembler";
+  };
+}
+
diff --git a/pkgs/development/libraries/frida/default.nix b/pkgs/development/libraries/frida/default.nix
new file mode 100644
index 000000000000..ace726a1a014
--- /dev/null
+++ b/pkgs/development/libraries/frida/default.nix
@@ -0,0 +1,16 @@
+{ lib, pkgs, fetchFromGitHub }:
+
+lib.makeScope pkgs.newScope (self: with self; {
+  # frida uses a "creative" structure in which they have a large repo with a
+  # bunch of submodules, and they only tag the main repo, so we have to do
+  # this.
+  srcs = builtins.fromJSON (builtins.readFile ./versions.json);
+
+  capstone = callPackage ./capstone { inherit (self) srcs; };
+
+  frida-gum-unwrapped = callPackage ./frida-gum { inherit (self) srcs; };
+  wrapFridaLib = callPackage ./lib-wrapper.nix { inherit (self) srcs platforms; };
+  frida-gum = self.wrapFridaLib { unwrapped = self.frida-gum-unwrapped; devkitName = "frida-gum"; };
+
+  platforms = callPackage ./platforms.nix { };
+})
diff --git a/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
new file mode 100644
index 000000000000..9ecffc40f3ef
--- /dev/null
+++ b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
@@ -0,0 +1,29 @@
+diff --git a/releng/devkit.py b/releng/devkit.py
+index 45a422a..109d297 100755
+--- a/releng/devkit.py
++++ b/releng/devkit.py
+@@ -11,6 +11,7 @@ import shlex
+ import shutil
+ import subprocess
+ import tempfile
++import os
+ 
+ if platform.system() == "Windows":
+     import winenv
+@@ -19,6 +20,7 @@ if platform.system() == "Windows":
+ 
+ 
+ FRIDA_ROOT = Path(__file__).resolve().parent.parent
++FRIDA_ROOT2 = Path(os.environ['FRIDA_LIB_ROOT'])
+ 
+ INCLUDE_PATTERN = re.compile("#include\s+[<\"](.*?)[>\"]")
+ 
+@@ -162,7 +164,7 @@ def generate_header(package, host, kit, flavor, meson_config, umbrella_header_pa
+             check=True).stdout
+         header_lines = header_dependencies.strip().split("\n")[1:]
+         header_files = [Path(line.rstrip("\\").strip()) for line in header_lines]
+-        header_files = [h for h in header_files if h.is_relative_to(FRIDA_ROOT)]
++        header_files = [h for h in header_files if h.is_relative_to(FRIDA_ROOT) or h.is_relative_to(FRIDA_ROOT2)]
+ 
+     devkit_header_lines = []
+     umbrella_header = header_files[0]
diff --git a/pkgs/development/libraries/frida/frida-gum/0001-use-libdwarf-0.0-libdwarf-20210528.patch b/pkgs/development/libraries/frida/frida-gum/0001-use-libdwarf-0.0-libdwarf-20210528.patch
new file mode 100644
index 000000000000..89ed3edd024d
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/0001-use-libdwarf-0.0-libdwarf-20210528.patch
@@ -0,0 +1,25 @@
+From ba0c5b7958484042b28b310ef30533f5d8e10e16 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Wed, 1 Feb 2023 09:49:02 +0100
+Subject: [PATCH 1/5] use libdwarf 0.0 = libdwarf 20210528
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 0ad28b24..1d607a50 100644
+--- a/meson.build
++++ b/meson.build
+@@ -483,7 +483,7 @@ if host_os_family in ['linux', 'freebsd', 'qnx']
+     endif
+   endif
+ 
+-  libdwarf_dep = dependency('libdwarf', required: false)
++  libdwarf_dep = dependency('libdwarf', required: false, version: '< 0.1')
+   if not libdwarf_dep.found()
+     found = false
+     if not meson.is_cross_build()
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/frida/frida-gum/0002-use-libdwarf-0.1.patch b/pkgs/development/libraries/frida/frida-gum/0002-use-libdwarf-0.1.patch
new file mode 100644
index 000000000000..68383426252a
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/0002-use-libdwarf-0.1.patch
@@ -0,0 +1,158 @@
+From e10ebde67981ecf888d48b3f8ea22bf914ec8c70 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Wed, 1 Feb 2023 10:50:13 +0100
+Subject: [PATCH 2/5] use libdwarf 0.1
+
+---
+ gum/backend-libdwarf/gumsymbolutil-libdwarf.c | 40 ++++++++++++++-----
+ meson.build                                   |  4 +-
+ 2 files changed, 31 insertions(+), 13 deletions(-)
+
+diff --git a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+index 87449c0a..b64438da 100644
+--- a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
++++ b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+@@ -755,6 +755,7 @@ gum_symbol_util_deinitialize (void)
+   gum_module_entries = NULL;
+ }
+ 
++// unused
+ static void
+ gum_on_dwarf_error (Dwarf_Error error,
+                     Dwarf_Ptr errarg)
+@@ -779,7 +780,8 @@ gum_find_cu_die_by_virtual_address (Dwarf_Debug dbg,
+     return NULL;
+ 
+   result = NULL;
+-  dwarf_offdie (dbg, op.cu_die_offset, &result, NULL);
++  // TODO is_info? TRUE = debug_info, FALSE = debug_types
++  dwarf_offdie_b (dbg, op.cu_die_offset, TRUE, &result, NULL);
+ 
+   return result;
+ }
+@@ -795,6 +797,8 @@ gum_store_cu_die_offset_if_containing_address (const GumCuDieDetails * details,
+   Dwarf_Off ranges_offset;
+   Dwarf_Ranges * ranges;
+   Dwarf_Signed range_count, range_index;
++  Dwarf_Off real_offset; // unused
++  Dwarf_Unsigned byte_count; // unused
+ 
+   if (gum_read_attribute_address (dbg, die, DW_AT_low_pc, &low_pc) &&
+       dwarf_attr (die, DW_AT_high_pc, &high_pc_attr, NULL) == DW_DLV_OK)
+@@ -827,8 +831,8 @@ gum_store_cu_die_offset_if_containing_address (const GumCuDieDetails * details,
+   if (!gum_read_attribute_offset (dbg, die, DW_AT_ranges, &ranges_offset))
+     goto skip;
+ 
+-  if (dwarf_get_ranges_a (dbg, ranges_offset, die, &ranges, &range_count, NULL,
+-      NULL) != DW_DLV_OK)
++  if (dwarf_get_ranges_b (dbg, ranges_offset, die, &real_offset, &ranges, &range_count,
++      &byte_count, NULL) != DW_DLV_OK)
+     goto skip;
+ 
+   for (range_index = 0; range_index < range_count; range_index++)
+@@ -932,10 +936,14 @@ gum_find_line_by_virtual_address (Dwarf_Debug dbg,
+                                   GumDwarfSourceDetails * details)
+ {
+   gboolean success;
+-  Dwarf_Line * lines;
+-  Dwarf_Signed line_count, line_index;
+-
+-  if (dwarf_srclines (cu_die, &lines, &line_count, NULL) != DW_DLV_OK)
++  Dwarf_Line * lines = NULL;
++  Dwarf_Signed line_count = 0, line_index;
++  Dwarf_Line_Context line_context = 0;
++  Dwarf_Small table_count; // unused
++  Dwarf_Unsigned line_version; // unused
++
++  if (dwarf_srclines_b(cu_die, &line_version, &table_count, &line_context, NULL)
++      != DW_DLV_OK)
+     return FALSE;
+ 
+   success = FALSE;
+@@ -977,7 +985,7 @@ gum_find_line_by_virtual_address (Dwarf_Debug dbg,
+     }
+   }
+ 
+-  dwarf_srclines_dealloc (dbg, lines, line_count);
++  dwarf_srclines_dealloc_b (line_context);
+ 
+   return success;
+ }
+@@ -1062,7 +1070,8 @@ gum_enumerate_dies_recurse (Dwarf_Debug dbg,
+   {
+     int status;
+ 
+-    status = dwarf_siblingof (dbg, cur, &sibling, NULL);
++    // TODO is_info? TRUE = debug_info, FALSE = debug_types
++    status = dwarf_siblingof_b (dbg, cur, TRUE, &sibling, NULL);
+     dwarf_dealloc (dbg, cur, DW_DLA_DIE);
+     if (status != DW_DLV_OK)
+       break;
+@@ -1111,10 +1120,13 @@ gum_read_attribute_location (Dwarf_Debug dbg,
+   Dwarf_Unsigned loclist_count;
+   Dwarf_Locdesc_c loclist;
+   Dwarf_Small loclist_source;
++  Dwarf_Unsigned rawval1, rawval2; // unused
++  Dwarf_Bool debug_addr_unavailable; // unused
+   Dwarf_Unsigned expression_offset;
+   Dwarf_Unsigned locdesc_offset;
+   Dwarf_Small atom;
+   Dwarf_Unsigned op1, op2, op3;
++  Dwarf_Unsigned rawop1, rawop2, rawop3; // unused
+   Dwarf_Unsigned offset_for_branch;
+ 
+   success = FALSE;
+@@ -1128,9 +1140,12 @@ gum_read_attribute_location (Dwarf_Debug dbg,
+   if (count != 1)
+     goto invalid_locations;
+ 
+-  if (dwarf_get_locdesc_entry_c (locations,
++  if (dwarf_get_locdesc_entry_d (locations,
+       0,
+       &lle_value,
++      &rawval1,
++      &rawval2,
++      &debug_addr_unavailable,
+       &low_pc,
+       &high_pc,
+       &loclist_count,
+@@ -1148,12 +1163,15 @@ gum_read_attribute_location (Dwarf_Debug dbg,
+   if (loclist_count != 1)
+     goto invalid_locations;
+ 
+-  if (dwarf_get_location_op_value_c (loclist,
++  if (dwarf_get_location_op_value_d (loclist,
+       0,
+       &atom,
+       &op1,
+       &op2,
+       &op3,
++      &rawop1,
++      &rawop2,
++      &rawop3,
+       &offset_for_branch,
+       NULL) != DW_DLV_OK)
+   {
+diff --git a/meson.build b/meson.build
+index 1d607a50..7040ca6f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -483,13 +483,13 @@ if host_os_family in ['linux', 'freebsd', 'qnx']
+     endif
+   endif
+ 
+-  libdwarf_dep = dependency('libdwarf', required: false, version: '< 0.1')
++  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.1', '< 0.2'])
+   if not libdwarf_dep.found()
+     found = false
+     if not meson.is_cross_build()
+       foreach idir : ['/usr/include/libdwarf', '/usr/local/include/libdwarf']
+         inc_arg = '-I' + idir
+-        if not found and cc.has_header_symbol('libdwarf.h', 'dwarf_elf_init_b', args: inc_arg)
++        if not found and cc.has_header_symbol('libdwarf.h', 'dwarf_srclines_b', args: inc_arg)
+           libdwarf_dep = declare_dependency(compile_args: [inc_arg])
+           extra_libs_private += '-ldwarf'
+           extra_gir_args_private += '--extra-library=dwarf'
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/frida/frida-gum/0003-use-libdwarf-0.2.patch b/pkgs/development/libraries/frida/frida-gum/0003-use-libdwarf-0.2.patch
new file mode 100644
index 000000000000..52da43aa6602
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/0003-use-libdwarf-0.2.patch
@@ -0,0 +1,57 @@
+From 6ba74e6a06602487e301d2681af1d93615493e6f Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Wed, 1 Feb 2023 12:46:43 +0100
+Subject: [PATCH 3/5] use libdwarf 0.2
+
+---
+ gum/backend-libdwarf/gumsymbolutil-libdwarf.c | 13 +------------
+ meson.build                                   |  2 +-
+ 2 files changed, 2 insertions(+), 13 deletions(-)
+
+diff --git a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+index b64438da..65d9a949 100644
+--- a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
++++ b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+@@ -555,17 +555,6 @@ gum_module_entry_from_path_and_base (const gchar * path,
+   }
+ 
+   dbg = NULL;
+-  if (elf != NULL)
+-  {
+-    Dwarf_Error error = NULL;
+-
+-    if (dwarf_elf_init_b (elf, DW_DLC_READ, DW_GROUPNUMBER_ANY,
+-          gum_on_dwarf_error, NULL, &dbg, &error) != DW_DLV_OK)
+-    {
+-      dwarf_dealloc (dbg, error, DW_DLA_ERROR);
+-      error = NULL;
+-    }
+-  }
+ 
+   entry = g_slice_new (GumModuleEntry);
+   entry->module = module;
+@@ -583,7 +572,7 @@ static void
+ gum_module_entry_free (GumModuleEntry * entry)
+ {
+   if (entry->dbg != NULL)
+-    dwarf_finish (entry->dbg, NULL);
++    dwarf_finish (entry->dbg);
+ 
+   if (entry->elf != NULL)
+     elf_end (entry->elf);
+diff --git a/meson.build b/meson.build
+index 7040ca6f..9e81e11d 100644
+--- a/meson.build
++++ b/meson.build
+@@ -483,7 +483,7 @@ if host_os_family in ['linux', 'freebsd', 'qnx']
+     endif
+   endif
+ 
+-  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.1', '< 0.2'])
++  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.2', '< 0.3'])
+   if not libdwarf_dep.found()
+     found = false
+     if not meson.is_cross_build()
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/frida/frida-gum/0004-use-libdwarf-0.3.patch b/pkgs/development/libraries/frida/frida-gum/0004-use-libdwarf-0.3.patch
new file mode 100644
index 000000000000..d4a8d854071d
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/0004-use-libdwarf-0.3.patch
@@ -0,0 +1,39 @@
+From 4a449ce0b1b6267d4e1578dc263c79566b18712c Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Wed, 1 Feb 2023 13:04:23 +0100
+Subject: [PATCH 4/5] use libdwarf 0.3
+
+---
+ gum/backend-libdwarf/gumsymbolutil-libdwarf.c | 2 +-
+ meson.build                                   | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+index 65d9a949..727a8e96 100644
+--- a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
++++ b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+@@ -840,7 +840,7 @@ gum_store_cu_die_offset_if_containing_address (const GumCuDieDetails * details,
+     }
+   }
+ 
+-  dwarf_ranges_dealloc (dbg, ranges, range_count);
++  dwarf_dealloc_ranges (dbg, ranges, range_count);
+ 
+ skip:
+   return !op->found;
+diff --git a/meson.build b/meson.build
+index 9e81e11d..00e07f04 100644
+--- a/meson.build
++++ b/meson.build
+@@ -483,7 +483,7 @@ if host_os_family in ['linux', 'freebsd', 'qnx']
+     endif
+   endif
+ 
+-  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.2', '< 0.3'])
++  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.3', '< 0.4'])
+   if not libdwarf_dep.found()
+     found = false
+     if not meson.is_cross_build()
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/frida/frida-gum/0005-use-libdwarf-0.4-or-later.patch b/pkgs/development/libraries/frida/frida-gum/0005-use-libdwarf-0.4-or-later.patch
new file mode 100644
index 000000000000..222411e3293f
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/0005-use-libdwarf-0.4-or-later.patch
@@ -0,0 +1,56 @@
+From 36edf848f6cb61becd883277eaff2bf3c9b297e3 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Wed, 1 Feb 2023 13:32:40 +0100
+Subject: [PATCH 5/5] use libdwarf 0.4 or later
+
+---
+ gum/backend-libdwarf/gumsymbolutil-libdwarf.c | 7 ++-----
+ meson.build                                   | 2 +-
+ 2 files changed, 3 insertions(+), 6 deletions(-)
+
+diff --git a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+index 727a8e96..7ebda045 100644
+--- a/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
++++ b/gum/backend-libdwarf/gumsymbolutil-libdwarf.c
+@@ -1152,15 +1152,12 @@ gum_read_attribute_location (Dwarf_Debug dbg,
+   if (loclist_count != 1)
+     goto invalid_locations;
+ 
+-  if (dwarf_get_location_op_value_d (loclist,
++  if (dwarf_get_location_op_value_c (loclist,
+       0,
+       &atom,
+       &op1,
+       &op2,
+       &op3,
+-      &rawop1,
+-      &rawop2,
+-      &rawop3,
+       &offset_for_branch,
+       NULL) != DW_DLV_OK)
+   {
+@@ -1175,7 +1172,7 @@ gum_read_attribute_location (Dwarf_Debug dbg,
+   success = TRUE;
+ 
+ invalid_locations:
+-  dwarf_loc_head_c_dealloc (locations);
++  dwarf_dealloc_loc_head_c (locations);
+ 
+ invalid_type:
+   dwarf_dealloc (dbg, attribute, DW_DLA_ATTR);
+diff --git a/meson.build b/meson.build
+index 00e07f04..20d38c6b 100644
+--- a/meson.build
++++ b/meson.build
+@@ -483,7 +483,7 @@ if host_os_family in ['linux', 'freebsd', 'qnx']
+     endif
+   endif
+ 
+-  libdwarf_dep = dependency('libdwarf', required: false, version: ['>= 0.3', '< 0.4'])
++  libdwarf_dep = dependency('libdwarf', required: false, version: '>= 0.4')
+   if not libdwarf_dep.found()
+     found = false
+     if not meson.is_cross_build()
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/frida/frida-gum/default.nix b/pkgs/development/libraries/frida/frida-gum/default.nix
new file mode 100644
index 000000000000..f28b106d2919
--- /dev/null
+++ b/pkgs/development/libraries/frida/frida-gum/default.nix
@@ -0,0 +1,38 @@
+{ srcs, stdenv, fetchFromGitHub, meson, glib, pkg-config, capstone, lzma, libunwind, libelf, libdwarf, ninja, lib }:
+stdenv.mkDerivation {
+  pname = "frida-gum-unwrapped";
+  version = srcs.version;
+  src = fetchFromGitHub srcs.frida-gum;
+
+  # Rebase of https://github.com/frida/frida-gum/pull/711
+  patches = [
+    ./0001-use-libdwarf-0.0-libdwarf-20210528.patch
+    ./0002-use-libdwarf-0.1.patch
+    ./0003-use-libdwarf-0.2.patch
+    ./0004-use-libdwarf-0.3.patch
+    ./0005-use-libdwarf-0.4-or-later.patch
+  ];
+
+  buildInputs = [
+    glib
+    capstone
+    lzma
+    libunwind
+    libelf
+    libdwarf
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  meta = with lib; {
+    description = "Cross-platform instrumentation and introspection library written in C";
+    homepage = "https://github.com/frida/frida-gum";
+    license = licenses.wxWindows;
+    maintainers = with lib.maintainers; [ lf- ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/frida/lib-wrapper.nix b/pkgs/development/libraries/frida/lib-wrapper.nix
new file mode 100644
index 000000000000..c31496c5ebb8
--- /dev/null
+++ b/pkgs/development/libraries/frida/lib-wrapper.nix
@@ -0,0 +1,106 @@
+# A wrapper for a frida library that applies the weird release engineering
+# processes that produce the official devkit shape from a normal shaped meson
+# build.
+{ platforms
+, srcs
+, lib
+, stdenv
+, python3
+, fetchFromGitHub
+, pkg-config
+, pcre2
+, util-linuxMinimal
+, libselinux
+, libsepol
+, pcre
+}:
+{ unwrapped, devkitName }:
+# NOTE: this can change to a direct clone of the newly (2024-01-25, frida commit e53a678b) split out
+# releng module when that gets into a release.
+let
+  inherit (lib) boolToString;
+  srcWithReleng = fetchFromGitHub srcs.frida;
+
+  # FIXME(lf-): this is horrible and makes me sad
+  # We need to include the transitive dependencies of everything required by pkg-config. I have no
+  # idea why these aren't appropriately propagated.
+  transitiveDependencies = [
+    pcre2
+  ] ++ lib.optionals stdenv.isLinux [
+    util-linuxMinimal
+    libselinux
+    # required by libselinux
+    pcre
+    libsepol
+  ];
+
+  # edited from stdenv/generic/make-derivation.nix; this meson stuff is all basically just nonsense
+  # to convince the frida packaging that we are not doing crimes
+  cpuFamily = platform: with platform;
+    if isAarch32 then "arm"
+    else if isx86_32 then "x86"
+    else platform.uname.processor;
+
+  crossFile = builtins.toFile "cross-file.conf" ''
+    [constants]
+    common_flags = []
+    c_like_flags = []
+    linker_flags = []
+    cxx_like_flags = []
+    cxx_link_flags = []
+
+    [properties]
+    needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
+
+    [host_machine]
+    system = '${stdenv.targetPlatform.parsed.kernel.name}'
+    cpu_family = '${cpuFamily stdenv.targetPlatform}'
+    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
+    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
+
+    [binaries]
+    c = 'cc'
+    cpp = 'c++'
+    ar = 'ar'
+    pkgconfig = 'pkg-config'
+
+    [built-in options]
+    c_args = []
+    cpp_args = []
+    c_link_args = []
+  '';
+
+  fridaHost = platforms.platformToFridaHost stdenv.hostPlatform;
+in
+stdenv.mkDerivation {
+  pname = devkitName;
+  version = srcs.frida.rev;
+  buildInputs = [ unwrapped ] ++ unwrapped.buildInputs ++ transitiveDependencies;
+  nativeBuildInputs = [ python3 pkg-config ];
+
+  src = srcWithReleng;
+  dontConfigure = true;
+  dontBuild = true;
+
+  patches = [
+    # devkit.py looks for if headers are relative to the frida source root. This
+    # will never be the case due to nix pkg-config putting absolute paths
+    # there, so we just hack the script to also accept being relative to an
+    # env-var.
+    ./devkit-py-use-env-var-path.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+
+    # make up a build directory that looks like what frida wants and is totally bogus
+    mkdir -p build
+    ln -s ${crossFile} build/frida-${fridaHost}.txt
+    ln -s ${unwrapped} build/frida-${fridaHost}
+
+    python3 releng/devkit.py ${devkitName} ${fridaHost} $out
+  '';
+  env.FRIDA_LIB_ROOT = unwrapped;
+
+  meta = unwrapped.meta;
+}
diff --git a/pkgs/development/libraries/frida/platforms.nix b/pkgs/development/libraries/frida/platforms.nix
new file mode 100644
index 000000000000..12ee4418e892
--- /dev/null
+++ b/pkgs/development/libraries/frida/platforms.nix
@@ -0,0 +1,54 @@
+{ lib }:
+# Frida uses slightly nonstandard platform naming which we have to translate
+
+let
+  fridaHost = platform:
+    if platform.isDarwin then platform.darwinPlatform
+    else if platform.isLinux then (if platform.isAndroid then "android" else "linux")
+    else if platform.isFreeBSD then "freebsd"
+    else builtins.throw "unknown frida platform ${platform.config}";
+
+  fridaProcessor = name: if name == "aarch64" then "arm64" else name;
+  suffix = platform: if platform.isMusl then "-musl" else "";
+
+  # Here is a list from release 16.1.11:
+  knownFridaHosts = [
+    "android-arm"
+    "android-arm64"
+    "android-x86"
+    "android-x86_64"
+    "freebsd-arm64"
+    "freebsd-x86_64"
+    "ios-arm64-simulator"
+    "ios-arm64"
+    "ios-arm64e"
+    "ios-arm64eoabi"
+    "ios-x86_64-simulator"
+    "linux-arm64-musl"
+    "linux-arm64"
+    "linux-armhf"
+    "linux-mips"
+    "linux-mips64"
+    "linux-mips64el"
+    "linux-mipsel"
+    "linux-x86"
+    "linux-x86_64-musl"
+    "linux-x86_64"
+    "macos-arm64"
+    "macos-arm64e"
+    "macos-x86_64"
+    "qnx-armeabi"
+    "tvos-arm64-simulator"
+    "tvos-arm64"
+    "watchos-arm64-simulator"
+    "watchos-arm64"
+    "windows-x86"
+    "windows-x86_64"
+  ];
+
+  platformToFridaHost = platform: "${fridaHost platform}-${fridaProcessor platform.parsed.cpu.name}${suffix platform}";
+
+in
+{
+  inherit knownFridaHosts platformToFridaHost;
+}
diff --git a/pkgs/development/libraries/frida/platforms/test.nix b/pkgs/development/libraries/frida/platforms/test.nix
new file mode 100644
index 000000000000..cbcdfd13c175
--- /dev/null
+++ b/pkgs/development/libraries/frida/platforms/test.nix
@@ -0,0 +1,26 @@
+{ lib }:
+let platforms = import ../platforms.nix { inherit lib; };
+
+  inherit (platforms) knownFridaHosts platformToFridaHost;
+
+  test = nixSystem: fridaSystem:
+    let elaborated = lib.systems.elaborate nixSystem; in {
+      name = "test_${elaborated.config}";
+      value = {
+        expr = platformToFridaHost elaborated;
+        expected = builtins.seq
+          (lib.assertOneOf "tested fridaSystem" fridaSystem knownFridaHosts)
+          fridaSystem;
+      };
+    };
+  tests = builtins.listToAttrs (with lib.systems.examples; [
+    (test "x86_64-linux" "linux-x86_64")
+    (test "aarch64-linux" "linux-arm64")
+    (test aarch64-android "android-arm64")
+    (test x86_64-freebsd "freebsd-x86_64")
+    (test aarch64-multiplatform-musl "linux-arm64-musl")
+    # mystery: should this be arm64e? does nixpkgs even represent the CPU revision?
+    (test iphone64 "ios-arm64")
+  ]);
+in
+lib.runTests tests
diff --git a/pkgs/development/libraries/frida/update.py b/pkgs/development/libraries/frida/update.py
new file mode 100644
index 000000000000..b4a31fb6cb02
--- /dev/null
+++ b/pkgs/development/libraries/frida/update.py
@@ -0,0 +1,198 @@
+import json
+import textwrap
+import functools
+import re
+from typing import Any, Callable
+import subprocess
+import tempfile
+from pathlib import Path
+import dataclasses
+from concurrent.futures import ThreadPoolExecutor
+
+REPO = 'https://github.com/frida/frida'
+PREFETCH_THREADS = 4
+# things to fetch versions of from deps.mk
+DEPS_MK_NAMES = [
+    'capstone', 'libiconv', 'zlib', 'pcre2', 'libffi', 'glib', 'selinux'
+]
+
+
+def get_versions() -> dict[str, str]:
+    out = subprocess.check_output(['git', 'ls-remote', '--tags', REPO])
+
+    def translate_line(line: str):
+        [sha, refname] = line.split('\t')
+        refname = refname.removeprefix('refs/tags/')
+        return (refname, sha)
+
+    return dict(translate_line(l) for l in out.decode('utf-8').splitlines())
+
+
+def get_latest():
+    versions = get_versions()
+    versions_sorted = list(
+        sorted(versions.keys(),
+               key=lambda v: [int(comp) for comp in v.split('.')]))
+    return versions_sorted[-1]
+
+
+def get_module_versions(p: Path):
+    output = subprocess.check_output(
+        ['git', 'submodule', 'status', '--cached'], cwd=p).decode('utf-8')
+    """
+    format:
+    -7bcf6fcdf26afe9dae338deea3b7204880b1ae28 frida-clr
+    """
+
+    def translate_line(line: str):
+        [version, name] = line.removeprefix('-').split(' ')
+        return (name, version)
+
+    return dict(translate_line(l) for l in output.splitlines())
+
+
+GITHUB_URL_RE = re.compile(
+    r'https://github\.com/(?P<owner>[^/]+)/(?P<repo>[^/]+)')
+
+
+@dataclasses.dataclass
+class SubmoduleInfo:
+    owner: str | None
+    repo: str | None
+    rev: str
+    hash: str | None
+
+    def prefetch(self):
+        if self.hash: return
+        assert self.owner and self.repo
+        print('prefetching', self.owner, self.repo)
+        self.hash = prefetch_github(self.owner, self.repo, self.rev)
+
+    def apply_github_url(self, url: str):
+        gh_match = GITHUB_URL_RE.match(url)
+        if not gh_match:
+            raise ValueError('bad github url', url)
+        self.owner = gh_match.group('owner')
+        self.repo = gh_match.group('repo').removesuffix('.git')
+
+
+def extract_makefile_versions(p: Path):
+    # This is incredibly dirty, but it will work!
+    # Who needs a makefile parser anyway?
+    subprocess.check_call(['git', 'sparse-checkout', 'add', 'releng'],
+                          cwd=p / 'repo')
+    makefile_name = p / 'repo/print_versions.mk'
+
+    print_deps_content = '\n'.join(
+        f"\techo {name} $({name}_url) $({name}_version)"
+        for name in DEPS_MK_NAMES)
+    makefile = textwrap.dedent("""
+    include config.mk
+    include releng/deps.mk
+    print_deps:
+    """) + print_deps_content
+
+    with open(makefile_name, 'w') as fh:
+        fh.write(makefile)
+
+    output = subprocess.check_output(
+        ['make', '--silent', '-f', makefile_name, 'print_deps'],
+        cwd=p / 'repo')
+
+    def process_line(line: str):
+        [name, url, version] = line.split(' ')
+        return (name, url, version)
+
+    return [process_line(l) for l in output.decode('utf-8').splitlines()]
+
+
+def inject_makefile_versions(frida_version: str, p: Path,
+                             infos: dict[str, SubmoduleInfo]):
+    versions = extract_makefile_versions(p)
+    versions.append(('frida', REPO, frida_version))
+    print('deps.mk has:')
+    for (name, url, version) in versions:
+        print(f'{name}: {url} {version}')
+        infos[name] = SubmoduleInfo(rev=version,
+                                    owner=None,
+                                    repo=None,
+                                    hash=None)
+        infos[name].apply_github_url(url)
+
+
+def git_submod_config_get(p: Path) -> list[tuple[str, str]]:
+    output = subprocess.check_output(
+        ['git', 'config', '--file', p, '--null', '--get-regexp', 'submodule'])
+    settings_map = [
+        tuple(s.decode('utf-8').split('\n', 1)) for s in output.split(b'\0')
+        if s != b''
+    ]
+    return settings_map
+
+
+def get_gitmodules(
+    version: str,
+    add_extra_submodules: Callable[[Path, dict[str, SubmoduleInfo]],
+                                   None] = lambda *_: None):
+    with tempfile.TemporaryDirectory() as d:
+        dir_path = Path(d)
+        subprocess.check_call([
+            'git', 'clone', '--sparse', '--depth=1', '--filter=blob:none',
+            '-b', version, REPO, dir_path / 'repo'
+        ])
+
+        infos: dict[str, SubmoduleInfo] = {}
+        for (name, rev) in get_module_versions(dir_path / 'repo').items():
+            infos[name] = SubmoduleInfo(
+                owner=None,
+                repo=None,
+                rev=rev,
+                hash=None,
+            )
+        add_extra_submodules(dir_path, infos)
+
+        CONFIG_KEY_RE = re.compile(
+            r'submodule\.(?P<submod_name>.*)\.(?P<meta_kind>.*)')
+
+        for (cfg_name, cfg_value) in git_submod_config_get(dir_path /
+                                                           'repo/.gitmodules'):
+            match = CONFIG_KEY_RE.match(cfg_name)
+            if not match:
+                continue
+            submod_name = match.group('submod_name')
+            value_type = match.group('meta_kind')
+            if value_type == 'url':
+                infos[submod_name].apply_github_url(cfg_value)
+        return infos
+
+
+def prefetch_github(owner: str, repo: str, rev: str) -> str:
+    out = json.loads(
+        subprocess.check_output(
+            ['nix-prefetch-github', '--json', '--rev', rev, owner, repo]))
+    return out['hash']
+
+
+def write_version_info(version: str, infos: dict[str, SubmoduleInfo]):
+    tpe = ThreadPoolExecutor(PREFETCH_THREADS)
+    for info in infos.values():
+        tpe.submit(info.prefetch)
+    tpe.shutdown(wait=True)
+
+    infos2: dict[str, Any] = {
+        k: dataclasses.asdict(v)
+        for (k, v) in infos.items()
+    }
+    infos2['version'] = version
+    with open('versions.json', 'w') as fh:
+        json.dump(infos2, fh)
+        fh.write('\n')
+
+
+if __name__ == '__main__':
+    version = get_latest()
+    print('Latest version:', version)
+    write_version_info(
+        version,
+        get_gitmodules(version,
+                       functools.partial(inject_makefile_versions, version)))
diff --git a/pkgs/development/libraries/frida/versions.json b/pkgs/development/libraries/frida/versions.json
new file mode 100644
index 000000000000..a2242db45095
--- /dev/null
+++ b/pkgs/development/libraries/frida/versions.json
@@ -0,0 +1 @@
+{"frida-clr": {"owner": "frida", "repo": "frida-clr", "rev": "7bcf6fcdf26afe9dae338deea3b7204880b1ae28", "hash": "sha256-4xU3OOi3dUD/XfhbKy4tIQJmd1Nesuljp3vrrVRxlwY="}, "frida-core": {"owner": "frida", "repo": "frida-core", "rev": "d8ea44810bb5e61010b7cd2b0bda135780cc807b", "hash": "sha256-h7P1G29LRJShPAboIRTJOSwlglRYAvu4rhfbX8eVByE="}, "frida-go": {"owner": "frida", "repo": "frida-go", "rev": "3fbe7d32a186d7a5732909bf687408618a65f41f", "hash": "sha256-ktEppnq/rpGcAWZhq+Xr0i39Zt0NJW7Aa06T9q+Ec6g="}, "frida-gum": {"owner": "frida", "repo": "frida-gum", "rev": "ea6f3b3abc39fcf119e079e99d5669727cbef201", "hash": "sha256-jfjGddpwE+Sim4K+H8NJsdCs2EESVGchJfIcaRAtBUI="}, "frida-node": {"owner": "frida", "repo": "frida-node", "rev": "32f828c0df6afec8d71b6a414db0d370e305829a", "hash": "sha256-VUWFjrQ9bbpBcQ6FeMjj1WulI35Km9RbnEkU/ICggL0="}, "frida-python": {"owner": "frida", "repo": "frida-python", "rev": "ebd797e4bc248b8d895d68ebf244a34744cb3ea9", "hash": "sha256-MbQcXU53mi4RR6D97pYpQuZjqEN1Ian/AxRiJ2m37w0="}, "frida-qml": {"owner": "frida", "repo": "frida-qml", "rev": "604dba98b2243eb3ed0dce4b7f2d23911e86cc1c", "hash": "sha256-E4s3fcbVMOqEDSHlImQfUdBCFbcjgJw6p3PoU14bknE="}, "frida-swift": {"owner": "frida", "repo": "frida-swift", "rev": "e6a37b000237e46c3ce5948f9cd1939613324f25", "hash": "sha256-40Fq2FuJ5TPdUohOwMKEPLZ71TIdz0PSpgJcjqCcJC4="}, "frida-tools": {"owner": "frida", "repo": "frida-tools", "rev": "c10668fe4565754887027ae00ad54df9a07d140d", "hash": "sha256-seduNJH1AB8MQ15b89W4oGkmv2Ii7/0CiXesUHCAAGY="}, "releng/meson": {"owner": "frida", "repo": "meson", "rev": "0890cf807af41bb4e6c2984e9bfbacb19144c69a", "hash": "sha256-9uwcT9M+fv9lhcQABNgFSoFpkcz4Yi39Iw5qwqxzcCU="}, "capstone": {"owner": "frida", "repo": "capstone", "rev": "6ee04f102cbfb6f63c5401a4f346fff87448f97e", "hash": "sha256-UlFOg3SMiofdSokbkqfQZ4crJQDke+8rSlzJDjxt/w8="}, "libiconv": {"owner": "frida", "repo": "libiconv", "rev": "9732614f0ee778d58acccd802ffe907a1b0a3e7a", "hash": "sha256-j9jP+FPGRld4UKeAF2jOzOOdwi2O4kpkTkOhvcR11gY="}, "zlib": {"owner": "frida", "repo": "zlib", "rev": "a912d314d0812518d4bbd715a981e6c9484b550d", "hash": "sha256-YHXlH+2qGgEJCjm7O4p6UZqQcktvoIKeSwFO4v+J5NA="}, "pcre2": {"owner": "frida", "repo": "pcre2", "rev": "b47486922fdc3486499b310dc9cf903449700474", "hash": "sha256-+bpMIm6S5f9L171aThuMyh7dYdZI1sDqekF0L2QdwmE="}, "libffi": {"owner": "frida", "repo": "libffi", "rev": "938b07aa8280bcc4f92f08a0fdbb4ad81024bde0", "hash": "sha256-B2Sl9g9L49QaQlsrQRdv8XW2ns4TigrlPol6xpI/iEY="}, "glib": {"owner": "frida", "repo": "glib", "rev": "638b2073275bf1fde72b02bf507ef66c1f79743b", "hash": "sha256-A6qQaJMKKhyolzwjkm5sLLhdhDHbUxKYnhgl0gwhW8U="}, "selinux": {"owner": "frida", "repo": "selinux", "rev": "7d03ec4cd2e08e3bb0c2390a6e68beb3978e2816", "hash": "sha256-jZOGOFwqz5Mppk5/5Q4CpvLocJaoLkzeiE9PYMwO49g="}, "frida": {"owner": "frida", "repo": "frida", "rev": "16.1.8", "hash": "sha256-9YOR6baBo8Y5BoRexQiHdp/RqAblBOUevEXnP1abGbo="}, "version": "16.1.8"}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b89fcc3ecb6d..84e08bd32a6e 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -155,6 +155,8 @@ with pkgs;
 
   dotnet = recurseIntoAttrs (callPackages ./dotnet { });
 
+  frida = callPackage ../development/libraries/frida/platforms/test.nix { };
+
   makeHardcodeGsettingsPatch = callPackage ./make-hardcode-gsettings-patch { };
 
   makeWrapper = callPackage ./make-wrapper { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03769b97d6c5..b89296667386 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -689,6 +689,8 @@ with pkgs;
 
   frece = callPackage ../development/tools/frece { };
 
+  fridaPackages = recurseIntoAttrs (callPackage ../development/libraries/frida { });
+
   frida-tools = callPackage ../tools/security/frida-tools { };
 
   frink = callPackage ../development/tools/frink { };
