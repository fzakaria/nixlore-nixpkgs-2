From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] include vars in rescache
Date: Tue, 27 Dec 2022 00:55:32 +0000
Message-ID: <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893/commits/e54227ccb0aa2ffe341e6f287514f0942d3a5fc1
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ORIGIN needs handling. we'll just bail on anything with a $ in it
---
 .../development/libraries/glibc/ldcache.patch | 101 ++++++++++--------
 .../tools/misc/patchelf/ldcache.patch         |  43 +++++---
 2 files changed, 87 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
index 7a895dee8169..deac400231e4 100644
--- a/pkgs/development/libraries/glibc/ldcache.patch
+++ b/pkgs/development/libraries/glibc/ldcache.patch
@@ -1,8 +1,8 @@
 diff --git a/elf/dl-load.c b/elf/dl-load.c
-index 5b0ff41ee1..fc507542fb 100644
+index 5b0ff41ee1..f34758611d 100644
 --- a/elf/dl-load.c
 +++ b/elf/dl-load.c
-@@ -1999,6 +1999,80 @@ open_path (const char *name, size_t namelen, int mode,
+@@ -1999,6 +1999,62 @@ open_path (const char *name, size_t namelen, int mode,
    return -1;
  }
  
@@ -10,19 +10,11 @@ index 5b0ff41ee1..fc507542fb 100644
 +_dl_find_nixos_cache(struct link_map *loader)
 +{
 +  const ElfW(Phdr) *phdr = loader->l_phdr, *pend = phdr + loader->l_phnum;
-+  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+    _dl_debug_printf("find nixos cache %lx -> %lx\n", (long) phdr, (long) pend);
-+  for (; phdr != pend; phdr++) {
-+    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+      _dl_debug_printf("  try phdr %lx\n", (long) phdr);
++  for (; phdr != pend && loader->l_nixos_resolve_cache == NULL; phdr++) {
 +    if (phdr->p_type != PT_NOTE) continue;
 +    const ElfW(Nhdr) *nhdr = (const void *) (phdr->p_vaddr + loader->l_addr);
 +    size_t size = phdr->p_memsz;
-+    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+      _dl_debug_printf("    found notes %lx size %lx\n", (long) nhdr, (long) size);
 +    while (size >= sizeof *nhdr) {
-+      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+        _dl_debug_printf("      check note namesz %x descsz %x\n", nhdr->n_namesz, nhdr->n_descsz);
 +      const size_t noteSize = sizeof *nhdr + ALIGN_UP(nhdr->n_namesz, 4) + ALIGN_UP(nhdr->n_descsz, 4);
 +      if (size < noteSize) break;
 +      size -= noteSize;
@@ -34,73 +26,83 @@ index 5b0ff41ee1..fc507542fb 100644
 +          && nhdr->n_descsz > 2
 +          && desc[nhdr->n_descsz - 2] == '\0'
 +          && desc[nhdr->n_descsz - 1] == '\0') {
-+        if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+          _dl_debug_printf("      found!\n");
 +        return desc;
 +      }
 +      nhdr = (const void *) nhdr + noteSize;
 +    }
 +  }
 +
-+  return NULL;
++  return (void *) -1;
 +}
 +
 +static int
 +_dl_lookup_nixos_cache(struct link_map *loader, const char *name, char **realname)
 +{
-+  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+    _dl_debug_printf("lookup from cache %s\n", name);
-+  const char *entries = _dl_find_nixos_cache(loader);
-+  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+    _dl_debug_printf("  cache is %lx\n", (long) entries);
-+  if (entries == NULL)
++  if (loader->l_nixos_resolve_cache == NULL)
++    loader->l_nixos_resolve_cache = _dl_find_nixos_cache(loader);
++
++  if (loader->l_nixos_resolve_cache == (void *) -1)
 +    return 0;
 +
++  const char *entries = loader->l_nixos_resolve_cache;
 +  while (entries[0] != '\0') {
 +    const char *ename = entries;
 +    const char *epath = ename + strlen(ename) + 1;
 +    if (epath[0] == '\0') {
-+      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+        _dl_debug_printf("    broken cache\n");
++      loader->l_nixos_resolve_cache = (void *) -1;
 +      return 0;
 +    }
-+    if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+      _dl_debug_printf("    match %s\n", ename);
 +    if (strcmp(name, ename) == 0) {
-+      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+        _dl_debug_printf("    found: %s\n", epath);
 +      *realname = strdup(epath);
 +      return *realname != NULL;
 +    }
 +    entries = epath + strlen(epath) + 1;
 +  }
 +
-+  if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-+    _dl_debug_printf("  not found\n");
 +  return 0;
 +}
 +
  /* Map in the shared object file NAME.  */
  
  struct link_map *
-@@ -2142,6 +2216,22 @@ _dl_map_object (struct link_map *loader, const char *name,
+@@ -2009,6 +2065,7 @@ _dl_map_object (struct link_map *loader, const char *name,
+   const char *origname = NULL;
+   char *realname;
+   char *name_copy;
++  char *rescache;
+   struct link_map *l;
+   struct filebuf fb;
+ 
+@@ -2142,6 +2199,34 @@ _dl_map_object (struct link_map *loader, const char *name,
  			loader ?: GL(dl_ns)[LM_ID_BASE]._ns_loaded,
  			LA_SER_LIBPATH, &found_other_class);
  
-+      /* look at nixos resolution cache notes, if available. we'll only
-+         check the loader itself (no fallbacks) because this is only a
-+         cache, and on some architectures (eg armv7) neither loader nor
-+         the GL(dl_ns)[x]._ns_loaded fallback are set during initial
-+         load when running ld.so explicitly. loader *is* set when running
-+         normally, so we'll always hit the cache if it exists. */
-+      if (loader != NULL
-+          && fd == -1
-+          && _dl_lookup_nixos_cache(loader, name, &realname)) {
-+        fd = open_verify (realname, fd, &fb, loader,
-+                          LA_SER_RUNPATH, mode, &found_other_class,
-+                          false);
-+        if (fd == -1)
-+          free(realname);
++      /* try the runpath resolution cache. */
++      if (fd == -1 && _dl_lookup_nixos_cache(loader, name, &rescache)) {
++	char* tmp = rescache, *iter;
++	while ((iter = strsep(&tmp, ":"))) {
++	  if (iter[0] == '?') {
++	    struct r_search_path_struct sp;
++	    if (decompose_rpath(&sp, iter + 1, loader, "RESCACHE")) {
++	      fd = open_path (name, namelen, mode,
++			      &sp, &realname, &fb, loader,
++			      LA_SER_RUNPATH, &found_other_class);
++	      if (sp.dirs != (void*) -1)
++		free(sp.dirs);
++	    }
++	  } else {
++	    realname = strdup(iter + 1);
++	    fd = open_verify (realname, fd,
++			      &fb, loader ?: GL(dl_ns)[nsid]._ns_loaded,
++			      LA_SER_RUNPATH, mode, &found_other_class,
++			      false);
++	    if (fd == -1)
++	      free(realname);
++	  }
++	  if (fd != -1)
++	    break;
++	}
++	free(rescache);
 +      }
 +
        /* Look at the RUNPATH information for this binary.  */
@@ -134,3 +136,16 @@ index 0735f6b579..7b9b74a4bc 100644
  /* Defined note types for GNU systems.  */
  
  /* ABI information.  The descriptor consists of words:
+diff --git a/include/link.h b/include/link.h
+index bef2820b40..b3dea3c5b1 100644
+--- a/include/link.h
++++ b/include/link.h
+@@ -349,6 +349,8 @@ struct link_map
+     size_t l_relro_size;
+ 
+     unsigned long long int l_serial;
++
++    const char *l_nixos_resolve_cache;
+   };
+ 
+ #include <dl-relocate-ld.h>
diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
index 21516b678574..3d217f63b377 100644
--- a/pkgs/development/tools/misc/patchelf/ldcache.patch
+++ b/pkgs/development/tools/misc/patchelf/ldcache.patch
@@ -28,7 +28,7 @@ index 702f2e6..75c9020 100644
  
  /* ABI information.  The descriptor consists of words:
 diff --git a/src/patchelf.cc b/src/patchelf.cc
-index 49accae..eca68bb 100644
+index 49accae..8d7ff52 100644
 --- a/src/patchelf.cc
 +++ b/src/patchelf.cc
 @@ -20,6 +20,7 @@
@@ -91,7 +91,7 @@ index 49accae..eca68bb 100644
      if (!noSort) {
          sortPhdrs();
      }
-@@ -1619,6 +1640,160 @@ void ElfFile<ElfFileParamNames>::addNeeded(const std::set<std::string> & libs)
+@@ -1619,6 +1640,166 @@ void ElfFile<ElfFileParamNames>::addNeeded(const std::set<std::string> & libs)
      this->rewriteSections();
  }
  
@@ -122,15 +122,21 @@ index 49accae..eca68bb 100644
 +    // TODO remove old phdr
 +    // TODO nuke/rebuild rescache when changing rpath
 +    for (const auto &dir : runpath) {
-+        // ignore directories with glibc-hwcaps subdirs. they're rare enough to
++        // treat everything that could be a variable as a raw path element for simplicity.
++        // this is correct in the vast majority of cases, in the others it just optimizes
++        // less.
++        const auto hasVar = dir.find("$") != std::string::npos;
++
++        // bail on directories with glibc-hwcaps subdirs. they're rare enough to
 +        // not be worth handling, and fussy enough to stay away from for good measure.
-+        if (access((dir + "/glibc-hwcaps").c_str(), F_OK) == 0)
-+            continue;
++        const auto hasHwcaps = access((dir + "/glibc-hwcaps").c_str(), F_OK) == 0;
++
 +        for (const auto &dep : needed) {
-+            if (cache.count(dep) > 0)
-+                continue;
-+            if (access((dir + "/" + dep).c_str(), R_OK) == 0) {
-+                cache.emplace(dep, dir + "/" + dep);
++            const auto dpath = dir + "/" + dep;
++            if (hasVar || hasHwcaps || access(dpath.c_str(), R_OK) == 0) {
++                auto& cpath = cache[dep];
++                if (!cpath.empty()) cpath += ':';
++                cpath += hasVar || hasHwcaps ? "?" + dir : "=" + dpath;
 +            }
 +        }
 +    }
@@ -252,7 +258,7 @@ index 49accae..eca68bb 100644
  template<ElfFileParams>
  void ElfFile<ElfFileParamNames>::printNeededLibs() // const
  {
-@@ -1749,6 +1924,7 @@ static bool removeRPath = false;
+@@ -1749,6 +1930,7 @@ static bool removeRPath = false;
  static bool setRPath = false;
  static bool addRPath = false;
  static bool addDebugTag = false;
@@ -260,7 +266,7 @@ index 49accae..eca68bb 100644
  static bool printRPath = false;
  static std::string newRPath;
  static std::set<std::string> neededLibsToRemove;
-@@ -1785,6 +1961,9 @@ static void patchElf2(ElfFile && elfFile, const FileContents & fileContents, con
+@@ -1785,6 +1967,9 @@ static void patchElf2(ElfFile && elfFile, const FileContents & fileContents, con
      else if (addRPath)
          elfFile.modifyRPath(elfFile.rpAdd, {}, newRPath);
  
@@ -270,7 +276,7 @@ index 49accae..eca68bb 100644
      if (printNeeded) elfFile.printNeededLibs();
  
      elfFile.removeNeeded(neededLibsToRemove);
-@@ -1817,9 +1996,9 @@ static void patchElf()
+@@ -1817,9 +2002,9 @@ static void patchElf()
          const std::string & outputFileName2 = outputFileName.empty() ? fileName : outputFileName;
  
          if (getElfType(fileContents).is32Bit)
@@ -282,7 +288,7 @@ index 49accae..eca68bb 100644
      }
  }
  
-@@ -1856,6 +2035,7 @@ void showHelp(const std::string & progName)
+@@ -1856,6 +2041,7 @@ void showHelp(const std::string & progName)
    [--no-sort]\t\tDo not sort program+section headers; useful for debugging patchelf.\n\
    [--clear-symbol-version SYMBOL]\n\
    [--add-debug-tag]\n\
@@ -290,7 +296,7 @@ index 49accae..eca68bb 100644
    [--output FILE]\n\
    [--debug]\n\
    [--version]\n\
-@@ -1970,6 +2150,9 @@ int mainWrapped(int argc, char * * argv)
+@@ -1970,6 +2156,9 @@ int mainWrapped(int argc, char * * argv)
          else if (arg == "--add-debug-tag") {
              addDebugTag = true;
          }
@@ -300,6 +306,15 @@ index 49accae..eca68bb 100644
          else if (arg == "--help" || arg == "-h" ) {
              showHelp(argv[0]);
              return 0;
+@@ -1984,6 +2173,8 @@ int mainWrapped(int argc, char * * argv)
+     }
+ 
+     if (fileNames.empty()) error("missing filename");
++    if (forceRPath && buildResolutionCache)
++        error("resolution cache not available for RPATH");
+ 
+     if (!outputFileName.empty() && fileNames.size() != 1)
+         error("--output option only allowed with single input file");
 diff --git a/src/patchelf.h b/src/patchelf.h
 index 33ecfc3..620297c 100644
 --- a/src/patchelf.h
