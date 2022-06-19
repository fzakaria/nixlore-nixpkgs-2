From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: if targetPlatform.isMips: apply patchelf/pull/380
Date: Sun, 19 Jun 2022 05:16:22 +0000
Message-ID: <178207.patch.12618e79868f@nixpkgs.nixlore.dev>
In-Reply-To: <178207@nixpkgs.nixlore.dev>
References: <178207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178207/commits/12618e79868f81165f3fb5ae614183b715849ab6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR applies the patches which fix a MIPS-specific bug in patchelf.
The patches are applied only if targetPlatform.isMips in order to:

1. Not cause a mass-rebuild on the mainstream platforms

2. Make this PR acceptable for inclusion in `master` rather than
   `staging`.

This is the very last commit needed in order for Hydra to be able to
produce a bootstrap-files tarball for mips64el (the other one is in
`staging-next`).

This PR can be reverted after the next release of patchelf lands in
nixpkgs.
---
 .../tools/misc/patchelf/default.nix           | 10 +++
 .../tools/misc/patchelf/patches/380.patch     | 90 +++++++++++++++++++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/tools/misc/patchelf/patches/380.patch

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index d51af9ca3327..855ae40fc5fb 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -15,6 +15,16 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
+
+  patches =
+    # This patch fixes a MIPS-specific bug in patchelf; we want Hydra
+    # to generate a bootstrap-files tarball for MIPS that includes
+    # this fix.  The patches below can be dropped on the next version bump.
+    lib.optionals stdenv.targetPlatform.isMips [
+      # https://github.com/NixOS/patchelf/pull/380
+      ./patches/380.patch
+    ];
+
   setupHook = [ ./setup-hook.sh ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/tools/misc/patchelf/patches/380.patch b/pkgs/development/tools/misc/patchelf/patches/380.patch
new file mode 100644
index 000000000000..6811550bb030
--- /dev/null
+++ b/pkgs/development/tools/misc/patchelf/patches/380.patch
@@ -0,0 +1,90 @@
+From 8db45c6a0c1a4dbbd492ac7fb59c1bca9460fe3e Mon Sep 17 00:00:00 2001
+From: Adam Joseph <adam@westernsemico.com>
+Date: Sat, 18 Jun 2022 21:45:22 -0700
+Subject: [PATCH 1/3] elf.h: resynchronize with glibc elf.h
+
+This commit adds two symbols (SHT_MIPS_XHASH and DT_MIPS_XHASH) found
+in glibc, and updates the value of DT_MIPS_NUM.  These changes were
+made to glibc in 23c1c256ae7b0f010d0fcaff60682b620887b164 on
+29-Aug-2019.
+---
+ src/elf.h | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/elf.h b/src/elf.h
+index b3e567c3..702f2e60 100644
+--- a/src/elf.h
++++ b/src/elf.h
+@@ -1400,6 +1400,7 @@ typedef struct
+ #define SHT_MIPS_EH_REGION	0x70000027
+ #define SHT_MIPS_XLATE_OLD	0x70000028
+ #define SHT_MIPS_PDR_EXCEPTION	0x70000029
++#define SHT_MIPS_XHASH          0x7000002b
+ 
+ /* Legal values for sh_flags field of Elf32_Shdr.  */
+ 
+@@ -1647,7 +1648,9 @@ typedef struct
+    in a PIE as it stores a relative offset from the address of the tag
+    rather than an absolute address.  */
+ #define DT_MIPS_RLD_MAP_REL  0x70000035
+-#define DT_MIPS_NUM          0x36
++/* GNU-style hash table with xlat.  */
++#define DT_MIPS_XHASH        0x70000036
++#define DT_MIPS_NUM          0x37
+ 
+ /* Legal values for DT_MIPS_FLAGS Elf32_Dyn entry.  */
+ 
+
+From 820da7be8d1e1a49c4831dcb3800ed3b9f11e8a6 Mon Sep 17 00:00:00 2001
+From: Adam Joseph <adam@westernsemico.com>
+Date: Sat, 18 Jun 2022 21:49:14 -0700
+Subject: [PATCH 2/3] patchelf.cc: handle DT_MIPS_XHASH and .MIPS.xhash
+
+glibc changed their ABI in commit
+23c1c256ae7b0f010d0fcaff60682b620887b164 on 2019-Aug-29, by changing
+the structure of the .gnu.hash data on MIPS and moving it to a
+different section.  We need to adapt to this change by glibc.
+
+Closes #368
+---
+ src/patchelf.cc | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/patchelf.cc b/src/patchelf.cc
+index 6882b288..08585139 100644
+--- a/src/patchelf.cc
++++ b/src/patchelf.cc
+@@ -990,6 +990,10 @@ void ElfFile<ElfFileParamNames>::rewriteHeaders(Elf_Addr phdrAddress)
+                 // some binaries might this section stripped
+                 // in which case we just ignore the value.
+                 if (shdr) dyn->d_un.d_ptr = (*shdr).get().sh_addr;
++	    } else if (d_tag == DT_MIPS_XHASH) {
++                // the .MIPS.xhash section was added to the glibc-ABI
++                // in commit 23c1c256ae7b0f010d0fcaff60682b620887b164
++                dyn->d_un.d_ptr = findSectionHeader(".MIPS.xhash").sh_addr;
+             } else if (d_tag == DT_JMPREL) {
+                 auto shdr = tryFindSectionHeader(".rel.plt");
+                 if (!shdr) shdr = tryFindSectionHeader(".rela.plt");
+
+From 7b155fda3105ceca5643cacbdd4207c4c4c59cf5 Mon Sep 17 00:00:00 2001
+From: Adam Joseph <adam@westernsemico.com>
+Date: Sat, 18 Jun 2022 22:44:04 -0700
+Subject: [PATCH 3/3] formatting: fix incorrect indentation in previous commit
+
+---
+ src/patchelf.cc | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/patchelf.cc b/src/patchelf.cc
+index 08585139..402b2bed 100644
+--- a/src/patchelf.cc
++++ b/src/patchelf.cc
+@@ -990,7 +990,7 @@ void ElfFile<ElfFileParamNames>::rewriteHeaders(Elf_Addr phdrAddress)
+                 // some binaries might this section stripped
+                 // in which case we just ignore the value.
+                 if (shdr) dyn->d_un.d_ptr = (*shdr).get().sh_addr;
+-	    } else if (d_tag == DT_MIPS_XHASH) {
++            } else if (d_tag == DT_MIPS_XHASH) {
+                 // the .MIPS.xhash section was added to the glibc-ABI
+                 // in commit 23c1c256ae7b0f010d0fcaff60682b620887b164
+                 dyn->d_un.d_ptr = findSectionHeader(".MIPS.xhash").sh_addr;
