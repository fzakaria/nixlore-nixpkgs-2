From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 27 Dec 2022 00:55:30 +0000
Message-ID: <207893.patch.f45568c82b85@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893/commits/f45568c82b856dbc19497bf76e208223a8faf46c
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                       |   4 +
 .../virtualization/qemu/default.nix           |   5 +-
 .../setup-hooks/generate-ld-cache.sh          |  20 ++
 pkgs/development/libraries/glibc/common.nix   |   3 +
 .../development/libraries/glibc/ldcache.patch | 136 +++++++
 .../tools/misc/patchelf/default.nix           |   4 +
 .../tools/misc/patchelf/ldcache.patch         | 334 ++++++++++++++++++
 pkgs/stdenv/generic/default.nix               |   2 +
 8 files changed, 506 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/generate-ld-cache.sh
 create mode 100644 pkgs/development/libraries/glibc/ldcache.patch
 create mode 100644 pkgs/development/tools/misc/patchelf/ldcache.patch

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 4a5e66caec7c..73619a974f10 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -184,6 +184,10 @@ rec {
               pulseSupport = false;
               smbdSupport = false;
               seccompSupport = false;
+              jackSupport = false;
+              alsaSupport = false;
+              libiscsiSupport = false;
+              docSupport = false;
               hostCpuTargets = [ "${final.qemuArch}-linux-user" ];
             };
             wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index c20a2c53d600..e2858990f59d 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -34,6 +34,7 @@
                     else null)
 , nixosTestRunner ? false
 , doCheck ? false
+, docSupport ? true
 , qemu  # for passthru.tests
 }:
 
@@ -141,7 +142,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--disable-strip" # We'll strip ourselves after separating debug info.
-    "--enable-docs"
     "--enable-tools"
     "--localstatedir=/var"
     "--sysconfdir=/etc"
@@ -168,7 +168,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional libiscsiSupport "--enable-libiscsi"
     ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
     ++ lib.optional uringSupport "--enable-linux-io-uring"
-    ++ lib.optional canokeySupport "--enable-canokey";
+    ++ lib.optional canokeySupport "--enable-canokey"
+    ++ lib.optional docSupport "--enable-docs";
 
   dontWrapGApps = true;
 
diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
new file mode 100644
index 000000000000..f0fe4e53e592
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
@@ -0,0 +1,20 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=('if [ -z "${dontGenerateLDCache-}" ]; then generateLDCache "$prefix"; fi')
+
+generateLDCache() {
+    local dir="$1"
+    [ -e "$dir" ] || return 0
+
+    echo "generating LD cache for ELF executables in $dir"
+
+    declare -a libDirs
+
+    local i
+    while IFS= read -r -d $'\0' i; do
+        if [[ "$i" =~ .build-id ]]; then continue; fi
+        if ! isELF "$i"; then continue; fi
+        echo "ld-caching $i"
+        patchelf --build-resolution-cache "$i" || true
+    done < <(find "$dir" -type f -print0)
+}
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index a3c2e4618493..2954b1f38ba8 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation ({
       ./nix-nss-open-files.patch
 
       ./0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
+
+      ./ldcache.patch
     ]
     ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
     ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch;
@@ -163,6 +165,7 @@ stdenv.mkDerivation ({
   # out as the first output is an exception exclusive to glibc
   outputs = [ "out" "bin" "dev" "static" ];
 
+  dontStrip = true;
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ bison python3Minimal ] ++ extraNativeBuildInputs;
diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
new file mode 100644
index 000000000000..7a895dee8169
--- /dev/null
+++ b/pkgs/development/libraries/glibc/ldcache.patch
@@ -0,0 +1,136 @@
+diff --git a/elf/dl-load.c b/elf/dl-load.c
+index 5b0ff41ee1..fc507542fb 100644
+--- a/elf/dl-load.c
++++ b/elf/dl-load.c
+@@ -1999,6 +1999,80 @@ open_path (const char *name, size_t namelen, int mode,
+   return -1;
+ }
+ 
++static const char *
++_dl_find_nixos_cache(struct link_map *loader)
++{
++  const ElfW(Phdr) *phdr = loader->l_phdr, *pend = phdr + loader->l_phnum;
++  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++    _dl_debug_printf("find nixos cache %lx -> %lx\n", (long) phdr, (long) pend);
++  for (; phdr != pend; phdr++) {
++    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++      _dl_debug_printf("  try phdr %lx\n", (long) phdr);
++    if (phdr->p_type != PT_NOTE) continue;
++    const ElfW(Nhdr) *nhdr = (const void *) (phdr->p_vaddr + loader->l_addr);
++    size_t size = phdr->p_memsz;
++    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++      _dl_debug_printf("    found notes %lx size %lx\n", (long) nhdr, (long) size);
++    while (size >= sizeof *nhdr) {
++      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++        _dl_debug_printf("      check note namesz %x descsz %x\n", nhdr->n_namesz, nhdr->n_descsz);
++      const size_t noteSize = sizeof *nhdr + ALIGN_UP(nhdr->n_namesz, 4) + ALIGN_UP(nhdr->n_descsz, 4);
++      if (size < noteSize) break;
++      size -= noteSize;
++      const char *nname = (const char *) (nhdr + 1);
++      const char *desc = (const char *) (nhdr + 1) + ALIGN_UP(nhdr->n_namesz, 4);
++      if (nhdr->n_namesz == sizeof ELF_NOTE_NIXOS
++          && memcmp(nname, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0
++          && nhdr->n_type == NT_NIXOS_LD_CACHE
++          && nhdr->n_descsz > 2
++          && desc[nhdr->n_descsz - 2] == '\0'
++          && desc[nhdr->n_descsz - 1] == '\0') {
++        if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++          _dl_debug_printf("      found!\n");
++        return desc;
++      }
++      nhdr = (const void *) nhdr + noteSize;
++    }
++  }
++
++  return NULL;
++}
++
++static int
++_dl_lookup_nixos_cache(struct link_map *loader, const char *name, char **realname)
++{
++  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++    _dl_debug_printf("lookup from cache %s\n", name);
++  const char *entries = _dl_find_nixos_cache(loader);
++  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++    _dl_debug_printf("  cache is %lx\n", (long) entries);
++  if (entries == NULL)
++    return 0;
++
++  while (entries[0] != '\0') {
++    const char *ename = entries;
++    const char *epath = ename + strlen(ename) + 1;
++    if (epath[0] == '\0') {
++      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++        _dl_debug_printf("    broken cache\n");
++      return 0;
++    }
++    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++      _dl_debug_printf("    match %s\n", ename);
++    if (strcmp(name, ename) == 0) {
++      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++        _dl_debug_printf("    found: %s\n", epath);
++      *realname = strdup(epath);
++      return *realname != NULL;
++    }
++    entries = epath + strlen(epath) + 1;
++  }
++
++  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
++    _dl_debug_printf("  not found\n");
++  return 0;
++}
++
+ /* Map in the shared object file NAME.  */
+ 
+ struct link_map *
+@@ -2142,6 +2216,22 @@ _dl_map_object (struct link_map *loader, const char *name,
+ 			loader ?: GL(dl_ns)[LM_ID_BASE]._ns_loaded,
+ 			LA_SER_LIBPATH, &found_other_class);
+ 
++      /* look at nixos resolution cache notes, if available. we'll only
++         check the loader itself (no fallbacks) because this is only a
++         cache, and on some architectures (eg armv7) neither loader nor
++         the GL(dl_ns)[x]._ns_loaded fallback are set during initial
++         load when running ld.so explicitly. loader *is* set when running
++         normally, so we'll always hit the cache if it exists. */
++      if (loader != NULL
++          && fd == -1
++          && _dl_lookup_nixos_cache(loader, name, &realname)) {
++        fd = open_verify (realname, fd, &fb, loader,
++                          LA_SER_RUNPATH, mode, &found_other_class,
++                          false);
++        if (fd == -1)
++          free(realname);
++      }
++
+       /* Look at the RUNPATH information for this binary.  */
+       if (fd == -1 && loader != NULL
+ 	  && cache_rpath (loader, &loader->l_runpath_dirs,
+diff --git a/elf/elf.h b/elf/elf.h
+index 0735f6b579..7b9b74a4bc 100644
+--- a/elf/elf.h
++++ b/elf/elf.h
+@@ -1261,12 +1261,23 @@ typedef struct
+ /* Note entries for freedesktop.org have this name.  */
+ #define ELF_NOTE_FDO		"FDO"
+ 
++/* Note entries for Nixpkgs/NixOS have this name.  */
++#define ELF_NOTE_NIXOS	"NixOS"
++
+ /* Defined types of notes for Solaris.  */
+ 
+ /* Value of descriptor (one word) is desired pagesize for the binary.  */
+ #define ELF_NOTE_PAGESIZE_HINT	1
+ 
+ 
++/* Defined note types for Nixpkgs/NixOS systems.  */
++
++/* Linker resolution cache. The descriptor consists of pairs of
++   null-terminated strings: (needed, libpath).
++   needed should match a DT_NEEDED entry, libpath provides the
++   search path for this single entry. */
++#define NT_NIXOS_LD_CACHE 0x63a86cb6
++
+ /* Defined note types for GNU systems.  */
+ 
+ /* ABI information.  The descriptor consists of words:
diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index fc71c4aa4ea4..cad4f5774f0d 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  patches = [
+    ./ldcache.patch
+  ];
+
   setupHook = [ ./setup-hook.sh ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
new file mode 100644
index 000000000000..21516b678574
--- /dev/null
+++ b/pkgs/development/tools/misc/patchelf/ldcache.patch
@@ -0,0 +1,334 @@
+diff --git a/src/elf.h b/src/elf.h
+index 702f2e6..75c9020 100644
+--- a/src/elf.h
++++ b/src/elf.h
+@@ -1001,12 +1001,24 @@ typedef struct
+ #define ELF_NOTE_GNU		"GNU"
+ 
+ 
++/* Note entries for Nixpkgs/NixOS have this name.  */
++#define ELF_NOTE_NIXOS	"NixOS"
++
+ /* Defined types of notes for Solaris.  */
+ 
+ /* Value of descriptor (one word) is desired pagesize for the binary.  */
+ #define ELF_NOTE_PAGESIZE_HINT	1
+ 
+ 
++/* Defined note types for Nixpkgs/NixOS systems.  */
++
++/* Linker resolution cache. The descriptor consists of pairs of
++   null-terminated strings: (needed, libpath).
++   needed should match a DT_NEEDED entry, libpath provides the
++   search path for this single entry. */
++#define NT_NIXOS_LD_CACHE 0x63a86cb6
++
++
+ /* Defined note types for GNU systems.  */
+ 
+ /* ABI information.  The descriptor consists of words:
+diff --git a/src/patchelf.cc b/src/patchelf.cc
+index 49accae..eca68bb 100644
+--- a/src/patchelf.cc
++++ b/src/patchelf.cc
+@@ -20,6 +20,7 @@
+ #include <limits>
+ #include <map>
+ #include <memory>
++#include <numeric>
+ #include <set>
+ #include <sstream>
+ #include <stdexcept>
+@@ -295,7 +296,7 @@ ElfFile<ElfFileParamNames>::ElfFile(FileContents fContents)
+ 
+ 
+ template<ElfFileParams>
+-unsigned int ElfFile<ElfFileParamNames>::getPageSize() const
++Elf_Addr ElfFile<ElfFileParamNames>::getPageSize() const
+ {
+     if (forcedPageSize > 0)
+         return forcedPageSize;
+@@ -447,6 +448,26 @@ void ElfFile<ElfFileParamNames>::shiftFile(unsigned int extraPages, Elf_Addr sta
+         }
+     }
+ 
++    // try to extend an existing PT_LOAD segment backwards. not doing this confuses
++    // everything since elf sections need no longer be contained in a single segment.
++    for (auto & phdr : phdrs) {
++        if (rdi(phdr.p_type) != PT_LOAD) continue;
++        if (rdi(phdr.p_offset) != shift) continue;
++        assert(rdi(phdr.p_vaddr) > shift);
++        wri(phdr.p_offset, 0);
++        wri(phdr.p_vaddr, wri(phdr.p_paddr, startPage));
++        wri(phdr.p_filesz, rdi(phdr.p_filesz) + shift);
++        wri(phdr.p_memsz, rdi(phdr.p_memsz) + shift);
++        // FIXME also make this segment writable because we may later relocate writable
++        // sections into it
++        wri(phdr.p_flags, rdi(phdr.p_flags) | PF_R | PF_W);
++        // FIXME rewriteSectionsExecutable should not expect an extra phdr instead
++        phdrs.resize(rdi(hdr()->e_phnum) + 1);
++        wri(hdr()->e_phnum, rdi(hdr()->e_phnum) + 1);
++        wri(phdrs.back().p_type, PT_NULL);
++        return;
++    }
++
+     /* Add a segment that maps the new program/section headers and
+        PT_INTERP segment into memory.  Otherwise glibc will choke. */
+     phdrs.resize(rdi(hdr()->e_phnum) + 1);
+@@ -940,7 +961,6 @@ void ElfFile<ElfFileParamNames>::rewriteSections()
+     } else error("unknown ELF type");
+ }
+ 
+-
+ template<ElfFileParams>
+ void ElfFile<ElfFileParamNames>::rewriteHeaders(Elf_Addr phdrAddress)
+ {
+@@ -957,6 +977,7 @@ void ElfFile<ElfFileParamNames>::rewriteHeaders(Elf_Addr phdrAddress)
+         }
+     }
+ 
++    assert(rdi(hdr()->e_phnum) == phdrs.size());
+     if (!noSort) {
+         sortPhdrs();
+     }
+@@ -1619,6 +1640,160 @@ void ElfFile<ElfFileParamNames>::addNeeded(const std::set<std::string> & libs)
+     this->rewriteSections();
+ }
+ 
++template<ElfFileParams>
++void ElfFile<ElfFileParamNames>::buildResolutionCache()
++{
++    const auto shdrDynamic = findSectionHeader(".dynamic");
++    const auto shdrDynStr = findSectionHeader(".dynstr");
++    const char *strTab = (char *)fileContents->data() + rdi(shdrDynStr.sh_offset);
++    const Elf_Dyn *dyn = (Elf_Dyn *) (fileContents->data() + rdi(shdrDynamic.sh_offset));
++
++    std::vector<std::string> needed, runpath;
++    std::map<std::string, std::string> cache;
++
++    // TODO tests for:
++    //   - add note to {static,dynamic} {library,executable}
++    //   - update note
++    //   - set-interpreter with note in place (initramfs extra-utils)
++    //   - set-rpath with note in place (initramfs extra-utils)
++    for (; rdi(dyn->d_tag) != DT_NULL; dyn++) {
++        if (rdi(dyn->d_tag) == DT_NEEDED) {
++            needed.emplace_back(strTab + rdi(dyn->d_un.d_val));
++        } else if (rdi(dyn->d_tag) == DT_RUNPATH) {
++            runpath = splitColonDelimitedString(strTab + rdi(dyn->d_un.d_val));
++        }
++    }
++
++    // TODO remove old phdr
++    // TODO nuke/rebuild rescache when changing rpath
++    for (const auto &dir : runpath) {
++        // ignore directories with glibc-hwcaps subdirs. they're rare enough to
++        // not be worth handling, and fussy enough to stay away from for good measure.
++        if (access((dir + "/glibc-hwcaps").c_str(), F_OK) == 0)
++            continue;
++        for (const auto &dep : needed) {
++            if (cache.count(dep) > 0)
++                continue;
++            if (access((dir + "/" + dep).c_str(), R_OK) == 0) {
++                cache.emplace(dep, dir + "/" + dep);
++            }
++        }
++    }
++
++    // leave the headers well enough alone if we can't resolve anything. this is
++    // especially important for glibc ld.so which indexes into its virtual memory
++    // using file offsets, but since it's static we don't want to touch it anyway.
++    if (cache.empty())
++        return;
++
++    for (const auto &[dep, dir] : cache)
++        debug("resolved %s to %s\n", dep.c_str(), dir.c_str());
++
++    const auto noteSize = std::accumulate(
++        cache.begin(), cache.end(), 1, // extra trailing '\0'
++        [](auto acc, const auto & p) { return acc + p.first.size() + p.second.size() + 2; });
++
++    static const char NOTE_NAME[] = ".note.nixos.ldcache";
++    const auto nameSize = roundUp(strlen(ELF_NOTE_NIXOS) + 1, 4);
++    const auto descSize = roundUp(noteSize, 4);
++    const auto cacheSectionSize = sizeof(Elf_Nhdr) + nameSize + descSize;
++
++    // ordinarily we could place our new note at the end of the current address space and end
++    // of file simultaneously, but qemu-user has a bug in its elf loader that'll detect an
++    // incorrect load base address (and thus phdrs table position) if n.p_offset < n.p_vaddr for
++    // the new PT_LOAD segment n covering the note and n.p_vaddr - n.p_offset < p.p_vaddr for
++    // the PT_PHDR segment p. for dynamic libraries this does not matter (because qemu does not
++    // load those), but executables will have to ensure that they do not cause such a condition.
++    // TODO add an assert to ensure we have the space for the note
++    const Elf_Addr noteAddr = [&] {
++        Elf_Addr addr = 0;
++        for (const auto & phdr : phdrs) {
++            if (rdi(phdr.p_type) != PT_LOAD) continue;
++            addr = std::max<Elf_Addr>(addr, rdi(phdr.p_vaddr) + rdi(phdr.p_memsz));
++        }
++        addr = roundUp(addr, getPageSize());
++
++        if (rdi(hdr()->e_type) == ET_EXEC) {
++            // find the smallest PT_LOAD p_vaddr - p_offset. note that this is *before*
++            // rewriteSections() adds a new PT_LOAD header that covers address space before
++            // the lowest current vaddr, but since rewriteSections() always adds these at the
++            // beginning of the file that offset will be even smaller and we may add more padding
++            // than is absolutely necessary, but never less.
++            Elf_Addr diff = ~0;
++            for (const auto & phdr : phdrs) {
++                if (rdi(phdr.p_type) != PT_LOAD) continue;
++                diff = std::min<Elf_Addr>(diff, rdi(phdr.p_vaddr) - rdi(phdr.p_offset));
++            }
++            addr += roundUp(diff, getPageSize());
++        }
++
++        return addr;
++    }();
++
++    const auto noteOffset = roundUp(fileContents->size(), getPageSize());
++    const auto shdrsOffset = roundUp(noteOffset + cacheSectionSize, sizeof(Elf_Shdr));
++    fileContents->resize(shdrsOffset + (shdrs.size() + 1) * sizeof(Elf_Shdr));
++
++    // HACK alloc new section header table because rewriting can't deal yet
++    wri(hdr()->e_shoff, shdrsOffset);
++
++    auto noteContents = fileContents->data() + noteOffset;
++    Elf_Nhdr &nhdr = *(Elf_Nhdr *) noteContents;
++    wri(nhdr.n_namesz, strlen(ELF_NOTE_NIXOS) + 1);
++    wri(nhdr.n_descsz, noteSize);
++    wri(nhdr.n_type, NT_NIXOS_LD_CACHE);
++    noteContents += sizeof(Elf_Nhdr);
++    memcpy(noteContents, ELF_NOTE_NIXOS, strlen(ELF_NOTE_NIXOS) + 1);
++    noteContents += nameSize;
++    for (const auto & [dep, dir] : cache) {
++        memcpy(noteContents, dep.data(), dep.size());
++        noteContents += dep.size() + 1;
++        memcpy(noteContents, dir.data(), dir.size());
++        noteContents += dir.size() + 1;
++    }
++
++    {
++        auto & loadPhdr = phdrs.emplace_back();
++        wri(loadPhdr.p_type, PT_LOAD);
++        wri(loadPhdr.p_offset, noteOffset);
++        wri(loadPhdr.p_vaddr, wri(loadPhdr.p_paddr, noteAddr));
++        wri(loadPhdr.p_filesz, wri(loadPhdr.p_memsz, cacheSectionSize));
++        wri(loadPhdr.p_flags, PF_R);
++        wri(loadPhdr.p_align, getPageSize());
++        wri(hdr()->e_phnum, rdi(hdr()->e_phnum) + 1);
++
++        auto & notePhdr = phdrs.emplace_back();
++        wri(notePhdr.p_type, PT_NOTE);
++        wri(notePhdr.p_offset, noteOffset);
++        wri(notePhdr.p_vaddr, wri(notePhdr.p_paddr, noteAddr));
++        wri(notePhdr.p_filesz, wri(notePhdr.p_memsz, cacheSectionSize));
++        wri(notePhdr.p_flags, PF_R);
++        wri(notePhdr.p_align, 4);
++        wri(hdr()->e_phnum, rdi(hdr()->e_phnum) + 1);
++
++        // this addition will let us replaceSection(.shstrtab), and thus rewriteSections()!
++        auto & noteShdr = shdrs.emplace_back();
++        wri(noteShdr.sh_name, sectionNames.size());
++        wri(noteShdr.sh_type, SHT_NOTE);
++        wri(noteShdr.sh_flags, SHF_ALLOC);
++        wri(noteShdr.sh_addr, noteAddr);
++        wri(noteShdr.sh_offset, noteOffset);
++        wri(noteShdr.sh_size, cacheSectionSize);
++        wri(noteShdr.sh_addralign, 4);
++        wri(hdr()->e_shnum, rdi(hdr()->e_shnum) + 1);
++    }
++
++    {
++        // .shstrtab is no longer the last section, so we can use replaceSection for this
++        sectionNames += NOTE_NAME;
++        sectionNames += '\0';
++        replaceSection(".shstrtab", sectionNames.size()) = sectionNames;
++    }
++
++    rewriteSections();
++    changed = true;
++}
++
+ template<ElfFileParams>
+ void ElfFile<ElfFileParamNames>::printNeededLibs() // const
+ {
+@@ -1749,6 +1924,7 @@ static bool removeRPath = false;
+ static bool setRPath = false;
+ static bool addRPath = false;
+ static bool addDebugTag = false;
++static bool buildResolutionCache = false;
+ static bool printRPath = false;
+ static std::string newRPath;
+ static std::set<std::string> neededLibsToRemove;
+@@ -1785,6 +1961,9 @@ static void patchElf2(ElfFile && elfFile, const FileContents & fileContents, con
+     else if (addRPath)
+         elfFile.modifyRPath(elfFile.rpAdd, {}, newRPath);
+ 
++    if (buildResolutionCache)
++        elfFile.buildResolutionCache();
++
+     if (printNeeded) elfFile.printNeededLibs();
+ 
+     elfFile.removeNeeded(neededLibsToRemove);
+@@ -1817,9 +1996,9 @@ static void patchElf()
+         const std::string & outputFileName2 = outputFileName.empty() ? fileName : outputFileName;
+ 
+         if (getElfType(fileContents).is32Bit)
+-            patchElf2(ElfFile<Elf32_Ehdr, Elf32_Phdr, Elf32_Shdr, Elf32_Addr, Elf32_Off, Elf32_Dyn, Elf32_Sym, Elf32_Verneed, Elf32_Versym>(fileContents), fileContents, outputFileName2);
++            patchElf2(ElfFile<Elf32_Ehdr, Elf32_Phdr, Elf32_Shdr, Elf32_Nhdr, Elf32_Addr, Elf32_Off, Elf32_Dyn, Elf32_Sym, Elf32_Verneed, Elf32_Versym>(fileContents), fileContents, outputFileName2);
+         else
+-            patchElf2(ElfFile<Elf64_Ehdr, Elf64_Phdr, Elf64_Shdr, Elf64_Addr, Elf64_Off, Elf64_Dyn, Elf64_Sym, Elf64_Verneed, Elf64_Versym>(fileContents), fileContents, outputFileName2);
++            patchElf2(ElfFile<Elf64_Ehdr, Elf64_Phdr, Elf64_Shdr, Elf64_Nhdr, Elf64_Addr, Elf64_Off, Elf64_Dyn, Elf64_Sym, Elf64_Verneed, Elf64_Versym>(fileContents), fileContents, outputFileName2);
+     }
+ }
+ 
+@@ -1856,6 +2035,7 @@ void showHelp(const std::string & progName)
+   [--no-sort]\t\tDo not sort program+section headers; useful for debugging patchelf.\n\
+   [--clear-symbol-version SYMBOL]\n\
+   [--add-debug-tag]\n\
++  [--build-resolution-cache]\n\
+   [--output FILE]\n\
+   [--debug]\n\
+   [--version]\n\
+@@ -1970,6 +2150,9 @@ int mainWrapped(int argc, char * * argv)
+         else if (arg == "--add-debug-tag") {
+             addDebugTag = true;
+         }
++        else if (arg == "--build-resolution-cache") {
++            buildResolutionCache = true;
++        }
+         else if (arg == "--help" || arg == "-h" ) {
+             showHelp(argv[0]);
+             return 0;
+diff --git a/src/patchelf.h b/src/patchelf.h
+index 33ecfc3..620297c 100644
+--- a/src/patchelf.h
++++ b/src/patchelf.h
+@@ -1,7 +1,7 @@
+ using FileContents = std::shared_ptr<std::vector<unsigned char>>;
+ 
+-#define ElfFileParams class Elf_Ehdr, class Elf_Phdr, class Elf_Shdr, class Elf_Addr, class Elf_Off, class Elf_Dyn, class Elf_Sym, class Elf_Verneed, class Elf_Versym
+-#define ElfFileParamNames Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Verneed, Elf_Versym
++#define ElfFileParams class Elf_Ehdr, class Elf_Phdr, class Elf_Shdr, class Elf_Nhdr, class Elf_Addr, class Elf_Off, class Elf_Dyn, class Elf_Sym, class Elf_Verneed, class Elf_Versym
++#define ElfFileParamNames Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Nhdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Verneed, Elf_Versym
+ 
+ template<ElfFileParams>
+ class ElfFile
+@@ -73,7 +73,7 @@ private:
+ 
+     friend struct CompShdr;
+ 
+-    unsigned int getPageSize() const;
++    Elf_Addr getPageSize() const;
+ 
+     void sortShdrs();
+ 
+@@ -127,6 +127,8 @@ public:
+ 
+     void replaceNeeded(const std::map<std::string, std::string> & libs);
+ 
++    void buildResolutionCache();
++
+     void printNeededLibs() /* should be const */;
+ 
+     void noDefaultLib();
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..311ea9a3b0ea 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -71,6 +71,8 @@ let
       ../../build-support/setup-hooks/reproducible-builds.sh
       ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
       ../../build-support/setup-hooks/strip.sh
+    ] ++ lib.optionals (hostPlatform.isLinux && hostPlatform.isGnu) [
+      ../../build-support/setup-hooks/generate-ld-cache.sh
     ] ++ lib.optionals hasCC [ cc ];
 
   defaultBuildInputs = extraBuildInputs;
