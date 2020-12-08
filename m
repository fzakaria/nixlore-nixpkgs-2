From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: add patch: false alarm for non overlapping sections
Date: Tue, 08 Dec 2020 09:47:49 +0000
Message-ID: <106340.patch.f9d5e1c8278c@nixpkgs.nixlore.dev>
In-Reply-To: <106340@nixpkgs.nixlore.dev>
References: <106340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106340/commits/f9d5e1c8278cbd05148859b05016c01889351c59
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with version 0.12, patchelf sometimes returns
an error complaining about overlapping sections:

> unsupported overlap of SHT_NOTE and PT_NOTE

This issue was reported for tsm-client:

https://github.com/NixOS/nixpkgs/issues/106257

There is a patch available in this pull request:

https://github.com/NixOS/patchelf/pull/230

This patch fixes tsm-client, maybe other packages as well.

This commit adds the patch to the nixpkgs patchelf build recipe.

Note that the patch may also be downloaded directly here:

https://github.com/NixOS/patchelf/pull/230.patch

However, in contrast to common nixpkgs policy,
the patch is not fetched with fetchpatch,
but is copied directly into nixpkgs tree.
This is necessary because patchelf
is a dependency of fetchpatch.
See also the note at the top of the patchelf build recipe
in pkgs/development/tools/misc/patchelf/default.nix .
---
 ...e-alarm-for-non-overlapping-sections.patch | 42 +++++++++++++++++++
 .../tools/misc/patchelf/default.nix           |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch

diff --git a/pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch b/pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch
new file mode 100644
index 000000000000..b0eb05723328
--- /dev/null
+++ b/pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch
@@ -0,0 +1,42 @@
+From 6edec83653ce1b5fc201ff6db93b966394766814 Mon Sep 17 00:00:00 2001
+From: rmnull <rmnull@users.noreply.github.com>
+Date: Tue, 18 Aug 2020 20:22:52 +0530
+Subject: [PATCH] mark phdrs synced with sections, avoid rechecking it when
+ syncing note sections to segments.
+
+This also serves as a bug fix when a previously synced note segment
+overlaps with another section and creates a false alarm.
+---
+ src/patchelf.cc | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/patchelf.cc b/src/patchelf.cc
+index 05ec793..622f0b6 100644
+--- a/src/patchelf.cc
++++ b/src/patchelf.cc
+@@ -669,6 +669,7 @@ void ElfFile<ElfFileParamNames>::writeReplacedSections(Elf_Off & curOff,
+             memset(contents + rdi(shdr.sh_offset), 'X', rdi(shdr.sh_size));
+     }
+ 
++    std::set<unsigned int> noted_phdrs = {};
+     for (auto & i : replacedSections) {
+         std::string sectionName = i.first;
+         auto & shdr = findSection(sectionName);
+@@ -721,7 +722,7 @@ void ElfFile<ElfFileParamNames>::writeReplacedSections(Elf_Off & curOff,
+                 shdr.sh_addralign = orig_shdr.sh_addralign;
+ 
+             for (unsigned int j = 0; j < phdrs.size(); ++j)
+-                if (rdi(phdrs[j].p_type) == PT_NOTE) {
++                if (rdi(phdrs[j].p_type) == PT_NOTE && noted_phdrs.find(j) == noted_phdrs.end()) {
+                     Elf_Off p_start = rdi(phdrs[j].p_offset);
+                     Elf_Off p_end = p_start + rdi(phdrs[j].p_filesz);
+                     Elf_Off s_start = rdi(orig_shdr.sh_offset);
+@@ -739,6 +740,8 @@ void ElfFile<ElfFileParamNames>::writeReplacedSections(Elf_Off & curOff,
+                     phdrs[j].p_offset = shdr.sh_offset;
+                     phdrs[j].p_vaddr = phdrs[j].p_paddr = shdr.sh_addr;
+                     phdrs[j].p_filesz = phdrs[j].p_memsz = shdr.sh_size;
++
++                    noted_phdrs.insert(j);
+                 }
+         }
+ 
diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 1d31709ccf0c..8a8d32d01b7e 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
     sha256 = "14npmdxppmh0ci140w8i8cy7zg1pnqg81a1mdsnza711ab7k36k9";
   };
 
+  patches = [
+    ./PR230-fix-false-alarm-for-non-overlapping-sections.patch
+  ];
+
   setupHook = [ ./setup-hook.sh ];
 
   # fails 8 out of 24 tests, problems when loading libc.so.6
