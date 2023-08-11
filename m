From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] glibc: update LD_FALLBACK_PATH patch 2.27 -> 2.33
Date: Fri, 11 Aug 2023 14:49:57 +0000
Message-ID: <248547.patch.460cf9027d92@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547/commits/460cf9027d9253c57e1809ebdf5614c62d7c5488
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/ld-fallback.patch         | 370 ++++++------------
 1 file changed, 126 insertions(+), 244 deletions(-)

diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
index 46eadaaf32f3..66e7a90b933f 100644
--- a/pkgs/development/libraries/glibc/ld-fallback.patch
+++ b/pkgs/development/libraries/glibc/ld-fallback.patch
@@ -1,153 +1,94 @@
 diff --git a/elf/dl-load.c b/elf/dl-load.c
-index aaaaaaa..bbbbbbb 100644
+index 9e2089cfaa..e560b09932 100644
 --- a/elf/dl-load.c
 +++ b/elf/dl-load.c
-@@ -90,20 +90,22 @@ struct filebuf
- #if __WORDSIZE == 32
- # define FILEBUF_SIZE 512
- #else
- # define FILEBUF_SIZE 832
- #endif
-   char buf[FILEBUF_SIZE] __attribute__ ((aligned (__alignof (ElfW(Ehdr)))));
- };
+@@ -99,6 +99,8 @@ int __stack_prot attribute_hidden attribute_relro
  
  /* This is the decomposed LD_LIBRARY_PATH search path.  */
- static struct r_search_path_struct env_path_list attribute_relro;
+ struct r_search_path_struct __rtld_env_path_list attribute_relro;
 +/* This is the decomposed LD_FALLBACK_PATH search path.  */
-+static struct r_search_path_struct fallback_path_list attribute_relro;
++struct r_search_path_struct __rtld_fallback_path_list attribute_relro;
  
  /* List of the hardware capabilities we might end up using.  */
- static const struct r_strlenpair *capstr attribute_relro;
- static size_t ncapstr attribute_relro;
- static size_t max_capstrlen attribute_relro;
- 
- 
- /* Get the generated information about the trusted directories.  Use
-    an array of concatenated strings to avoid relocations.  See
-    gen-trusted-dirs.awk.  */
-@@ -612,21 +614,21 @@ cache_rpath (struct link_map *l,
-     }
- 
-   /* Make sure the cache information is available.  */
-   return decompose_rpath (sp, (const char *) (D_PTR (l, l_info[DT_STRTAB])
- 					      + l->l_info[tag]->d_un.d_val),
- 			  l, what);
- }
- 
+ #ifdef SHARED
+@@ -683,6 +685,7 @@ cache_rpath (struct link_map *l,
  
  void
--_dl_init_paths (const char *llp)
-+_dl_init_paths (const char *llp, const char *lfp)
+ _dl_init_paths (const char *llp, const char *source,
++		const char *lfp, const char *fsource,
+ 		const char *glibc_hwcaps_prepend,
+ 		const char *glibc_hwcaps_mask)
  {
-   size_t idx;
-   const char *strp;
-   struct r_search_path_elem *pelem, **aelem;
-   size_t round_size;
-   struct link_map __attribute__ ((unused)) *l = NULL;
-   /* Initialize to please the compiler.  */
-   const char *errstring = NULL;
- 
-   /* Fill in the information about the application's RPATH and the
-@@ -760,20 +762,59 @@ _dl_init_paths (const char *llp)
-       if (env_path_list.dirs[0] == NULL)
- 	{
- 	  free (env_path_list.dirs);
- 	  env_path_list.dirs = (void *) -1;
- 	}
- 
-       env_path_list.malloced = 0;
+@@ -835,6 +838,45 @@ _dl_init_paths (const char *llp, const char *source,
      }
    else
-     env_path_list.dirs = (void *) -1;
+     __rtld_env_path_list.dirs = (void *) -1;
 +
 +  /* Made by copying the above followed by
 +      %s/llp/lfp/g
 +      %s/env_path_list/fallback_path_list/g
-+      %s/LIBRARY_PATH/FALLBACK_PATH/g
++      %s/source/fsource/g
 +   */
 +  if (lfp != NULL && *lfp != '\0')
 +    {
 +      char *lfp_tmp = strdupa (lfp);
 +
-+      /* Decompose the LD_FALLBACK_PATH contents.  First determine how many
++      /* Decompose the LD_LIBRARY_PATH contents.  First determine how many
 +	 elements it has.  */
 +      size_t nlfp = 1;
 +      for (const char *cp = lfp_tmp; *cp != '\0'; ++cp)
 +	if (*cp == ':' || *cp == ';')
 +	  ++nlfp;
 +
-+      fallback_path_list.dirs = (struct r_search_path_elem **)
++      __rtld_fallback_path_list.dirs = (struct r_search_path_elem **)
 +	malloc ((nlfp + 1) * sizeof (struct r_search_path_elem *));
-+      if (fallback_path_list.dirs == NULL)
++      if (__rtld_fallback_path_list.dirs == NULL)
 +	{
 +	  errstring = N_("cannot create cache for search path");
 +	  goto signal_error;
 +	}
 +
-+      (void) fillin_rpath (lfp_tmp, fallback_path_list.dirs, ":;",
-+			   "LD_FALLBACK_PATH", NULL, l);
++      (void) fillin_rpath (lfp_tmp, __rtld_fallback_path_list.dirs, ":;",
++			   fsource, NULL, l);
 +
-+      if (fallback_path_list.dirs[0] == NULL)
++      if (__rtld_fallback_path_list.dirs[0] == NULL)
 +	{
-+	  free (fallback_path_list.dirs);
-+	  fallback_path_list.dirs = (void *) -1;
++	  free (__rtld_fallback_path_list.dirs);
++	  __rtld_fallback_path_list.dirs = (void *) -1;
 +	}
 +
-+      fallback_path_list.malloced = 0;
++      __rtld_fallback_path_list.malloced = 0;
 +    }
 +  else
-+    fallback_path_list.dirs = (void *) -1;
++    __rtld_fallback_path_list.dirs = (void *) -1;
 +
  }
  
  
- static void
- __attribute__ ((noreturn, noinline))
- lose (int code, int fd, const char *name, char *realname, struct link_map *l,
-       const char *msg, struct r_debug *r, Lmid_t nsid)
- {
-   /* The file might already be closed.  */
-   if (fd != -1)
-@@ -1822,23 +1863,23 @@ open_path (const char *name, size_t namelen, int mode,
-   while (*++dirs != NULL);
- 
-   /* Remove the whole path if none of the directories exists.  */
-   if (__glibc_unlikely (! any))
-     {
-       /* Paths which were allocated using the minimal malloc() in ld.so
- 	 must not be freed using the general free() in libc.  */
+@@ -1997,9 +2039,10 @@ open_path (const char *name, size_t namelen, int mode,
        if (sps->malloced)
  	free (sps->dirs);
  
--      /* rtld_search_dirs and env_path_list are attribute_relro, therefore
-+      /* rtld_search_dirs, env_path_list, and fallback_path_list are attribute_relro, therefore
- 	 avoid writing into it.  */
--      if (sps != &rtld_search_dirs && sps != &env_path_list)
-+      if (sps != &rtld_search_dirs && sps != &env_path_list && sps != &fallback_path_list)
+-      /* __rtld_search_dirs and __rtld_env_path_list are
++      /* __rtld_search_dirs, __rtld_env_path_list,
++	 and __rtld_fallback_path_list are
+ 	 attribute_relro, therefore avoid writing to them.  */
+-      if (sps != &__rtld_search_dirs && sps != &__rtld_env_path_list)
++      if (sps != &__rtld_search_dirs && sps != &__rtld_env_path_list && sps != &__rtld_fallback_path_list)
  	sps->dirs = (void *) -1;
      }
  
-   return -1;
- }
- 
- /* Map in the shared object file NAME.  */
- 
- struct link_map *
- _dl_map_object (struct link_map *loader, const char *name,
-@@ -2058,20 +2099,27 @@ _dl_map_object (struct link_map *loader, const char *name,
- 				    false);
- 		  if (__glibc_likely (fd != -1))
- 		    realname = cached;
- 		  else
- 		    free (cached);
- 		}
- 	    }
+@@ -2233,6 +2276,17 @@ _dl_map_object (struct link_map *loader, const char *name,
  	}
  #endif
  
-+      /* Try the LD_FALLBACK_PATH environment variable. */
-+      if (fd == -1 && fallback_path_list.dirs != (void *) -1)
-+	fd = open_path (name, namelen, mode, &fallback_path_list,
++      /* Try the LD_FALLBACK_PATH environment variable.  */
++      /* Made by copying LD_LIBRARY_PATH snippet above followed by
++          %s/env_path_list/fallback_path_list/g
++          %s/LA_SER_LIBPATH/LA_SER_DEFAULT/g
++       */
++      if (fd == -1 && __rtld_fallback_path_list.dirs != (void *) -1)
++	fd = open_path (name, namelen, mode, &__rtld_fallback_path_list,
 +			&realname, &fb,
 +			loader ?: GL(dl_ns)[LM_ID_BASE]._ns_loaded,
 +			LA_SER_DEFAULT, &found_other_class);
@@ -155,121 +96,97 @@ index aaaaaaa..bbbbbbb 100644
        /* Finally, try the default path.  */
        if (fd == -1
  	  && ((l = loader ?: GL(dl_ns)[nsid]._ns_loaded) == NULL
- 	      || __glibc_likely (!(l->l_flags_1 & DF_1_NODEFLIB)))
- 	  && rtld_search_dirs.dirs != (void *) -1)
- 	fd = open_path (name, namelen, mode, &rtld_search_dirs,
- 			&realname, &fb, l, LA_SER_DEFAULT, &found_other_class);
- 
-       /* Add another newline when we are tracing the library loading.  */
-       if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
-@@ -2241,19 +2289,22 @@ _dl_rtld_di_serinfo (struct link_map *loader, Dl_serinfo *si, bool counting)
-   add_path (&p, &env_path_list, XXX_ENV);
- 
-   /* Look at the RUNPATH information for this binary.  */
-   if (cache_rpath (loader, &loader->l_runpath_dirs, DT_RUNPATH, "RUNPATH"))
-     add_path (&p, &loader->l_runpath_dirs, XXX_RUNPATH);
- 
-   /* XXX
+@@ -2416,6 +2470,8 @@ _dl_rtld_di_serinfo (struct link_map *loader, Dl_serinfo *si, bool counting)
       Here is where ld.so.cache gets checked, but we don't have
       a way to indicate that in the results for Dl_serinfo.  */
  
-+  /* Try the LD_FALLBACK_PATH environment variable.  */
-+  add_path (&p, &fallback_path_list, XXX_default);
++  add_path (&p, &__rtld_fallback_path_list, XXX_default);
 +
    /* Finally, try the default path.  */
    if (!(loader->l_flags_1 & DF_1_NODEFLIB))
-     add_path (&p, &rtld_search_dirs, XXX_default);
+     add_path (&p, &__rtld_search_dirs, XXX_default);
+diff --git a/elf/dl-main.h b/elf/dl-main.h
+index 3a5e13c739..24742b14cf 100644
+--- a/elf/dl-main.h
++++ b/elf/dl-main.h
+@@ -78,6 +78,12 @@ struct dl_main_state
+   /* Where library_path comes from.  LD_LIBRARY_PATH or --library-path.  */
+   const char *library_path_source;
+ 
++  /* The fallback search path.  */
++  const char *fallback_path;
++
++  /* Where fallback_path comes from.  LD_FALLBACK_PATH or --fallback-path.  */
++  const char *fallback_path_source;
++
+   /* The list preloaded objects from LD_PRELOAD.  */
+   const char *preloadlist;
  
-   if (counting)
-     /* Count the struct size before the string area, which we didn't
-        know before we completed dls_cnt.  */
-     si->dls_size += (char *) &si->dls_serpath[si->dls_cnt] - (char *) si;
+@@ -107,6 +113,7 @@ static inline void
+ call_init_paths (const struct dl_main_state *state)
+ {
+   _dl_init_paths (state->library_path, state->library_path_source,
++                  state->fallback_path, state->fallback_path_source,
+                   state->glibc_hwcaps_prepend, state->glibc_hwcaps_mask);
  }
+ 
 diff --git a/elf/dl-support.c b/elf/dl-support.c
-index 114f77a..ad67d48 100644
+index 7abb65d8e3..b76975d663 100644
 --- a/elf/dl-support.c
 +++ b/elf/dl-support.c
-@@ -315,21 +315,21 @@ _dl_non_dynamic_init (void)
-     HP_TIMING_NOW (_dl_cpuclock_offset);
- 
-   _dl_verbose = *(getenv ("LD_WARN") ?: "") == '\0' ? 0 : 1;
- 
-   /* Set up the data structures for the system-supplied DSO early,
-      so they can influence _dl_init_paths.  */
-   setup_vdso (NULL, NULL);
- 
+@@ -337,6 +337,7 @@ _dl_non_dynamic_init (void)
    /* Initialize the data structures for the search paths for shared
       objects.  */
--  _dl_init_paths (getenv ("LD_LIBRARY_PATH"));
-+  _dl_init_paths (getenv ("LD_LIBRARY_PATH"), getenv ("LD_FALLBACK_PATH"));
- 
-   /* Remember the last search directory added at startup.  */
-   _dl_init_all_dirs = GL(dl_all_dirs);
- 
-   _dl_lazy = *(getenv ("LD_BIND_NOW") ?: "") == '\0';
- 
-   _dl_bind_not = *(getenv ("LD_BIND_NOT") ?: "") != '\0';
- 
-   _dl_dynamic_weak = *(getenv ("LD_DYNAMIC_WEAK") ?: "") == '\0';
- 
+   _dl_init_paths (getenv ("LD_LIBRARY_PATH"), "LD_LIBRARY_PATH",
++		  getenv ("LD_FALLBACK_PATH"), "LD_FALLBACK_PATH",
+ 		  /* No glibc-hwcaps selection support in statically
+ 		     linked binaries.  */
+ 		  NULL, NULL);
+diff --git a/elf/dl-usage.c b/elf/dl-usage.c
+index 6e26818bd7..2cec74b4ad 100644
+--- a/elf/dl-usage.c
++++ b/elf/dl-usage.c
+@@ -247,6 +247,8 @@ setting environment variables (which would be inherited by subprocesses).\n\
+   --inhibit-cache       Do not use " LD_SO_CACHE "\n\
+   --library-path PATH   use given PATH instead of content of the environment\n\
+                         variable LD_LIBRARY_PATH\n\
++  --fallback-path PATH  use given PATH instead of content of the environment\n\
++                        variable LD_FALLBACK_PATH\n\
+   --glibc-hwcaps-prepend LIST\n\
+                         search glibc-hwcaps subdirectories in LIST\n\
+   --glibc-hwcaps-mask LIST\n\
 diff --git a/elf/rtld.c b/elf/rtld.c
-index 453f56e..48b319e 100644
+index 596b6ac3d9..85a152195e 100644
 --- a/elf/rtld.c
 +++ b/elf/rtld.c
-@@ -814,20 +814,22 @@ security_init (void)
-   /* We do not need the _dl_random value anymore.  The less
-      information we leave behind, the better, so clear the
-      variable.  */
-   _dl_random = NULL;
- }
- 
- #include "setup-vdso.h"
- 
- /* The library search path.  */
- static const char *library_path attribute_relro;
-+/* The fallback library search path.  */
-+static const char *fallback_path attribute_relro;
- /* The list preloaded objects.  */
- static const char *preloadlist attribute_relro;
- /* Nonzero if information about versions has to be printed.  */
- static int version_info attribute_relro;
- 
- /* The LD_PRELOAD environment variable gives list of libraries
-    separated by white space or colons that are loaded before the
-    executable's dependencies and prepended to the global scope list.
-    (If the binary is running setuid all elements containing a '/' are
-    ignored since it is insecure.)  Return the number of preloads
-@@ -1311,21 +1313,21 @@ of this helper program; chances are you did not intend to run this program.\n\
-   /* Set up the data structures for the system-supplied DSO early,
-      so they can influence _dl_init_paths.  */
-   setup_vdso (main_map, &first_preload);
- 
- #ifdef DL_SYSDEP_OSCHECK
-   DL_SYSDEP_OSCHECK (_dl_fatal_printf);
- #endif
- 
-   /* Initialize the data structures for the search paths for shared
-      objects.  */
--  _dl_init_paths (library_path);
-+  _dl_init_paths (library_path, fallback_path);
- 
-   /* Initialize _r_debug.  */
-   struct r_debug *r = _dl_debug_initialize (GL(dl_rtld_map).l_addr,
- 					    LM_ID_BASE);
-   r->r_state = RT_CONSISTENT;
- 
-   /* Put the link_map for ourselves on the chain so it can be found by
-      name.  Note that at this point the global chain of link maps contains
-      exactly one element, which is pointed to by dl_loaded.  */
-   if (! GL(dl_rtld_map).l_name)
-@@ -2575,20 +2577,29 @@ process_envvars (enum mode *modep)
- 	      && memcmp (envline, "DYNAMIC_WEAK", 12) == 0)
- 	    GLRO(dl_dynamic_weak) = 1;
- 	  break;
- 
- 	case 13:
- 	  /* We might have some extra environment variable with length 13
- 	     to handle.  */
+@@ -290,6 +290,8 @@ dl_main_state_init (struct dl_main_state *state)
+   audit_list_init (&state->audit_list);
+   state->library_path = NULL;
+   state->library_path_source = NULL;
++  state->fallback_path = NULL;
++  state->fallback_path_source = NULL;
+   state->preloadlist = NULL;
+   state->preloadarg = NULL;
+   state->glibc_hwcaps_prepend = NULL;
+@@ -1229,6 +1231,17 @@ dl_main (const ElfW(Phdr) *phdr,
+ 	    _dl_argc -= 2;
+ 	    _dl_argv += 2;
+ 	  }
++	else if (! strcmp (_dl_argv[1], "--fallback-path")
++		 && _dl_argc > 2)
++	  {
++	    state.fallback_path = _dl_argv[2];
++	    state.fallback_path_source = "--fallback-path";
++
++	    _dl_skip_args += 2;
++	    _dl_argc -= 2;
++	    _dl_argv += 2;
++	    // this line is to force git produce the correct diff
++	  }
+ 	else if (! strcmp (_dl_argv[1], "--inhibit-rpath")
+ 		 && _dl_argc > 2)
+ 	  {
+@@ -2781,6 +2794,16 @@ process_envvars (struct dl_main_state *state)
  #ifdef EXTRA_LD_ENVVARS_13
  	  EXTRA_LD_ENVVARS_13
  #endif
@@ -278,59 +195,31 @@ index 453f56e..48b319e 100644
 +	  if (!__libc_enable_secure
 +	      && memcmp (envline, "FALLBACK_PATH", 13) == 0)
 +	    {
-+	      fallback_path = &envline[14];
++	      state->fallback_path = &envline[14];
++	      state->fallback_path_source = "LD_FALLBACK_PATH";
 +	      break;
 +	    }
 +
  	  if (!__libc_enable_secure
  	      && memcmp (envline, "USE_LOAD_BIAS", 13) == 0)
  	    {
- 	      GLRO(dl_use_load_bias) = envline[14] == '1' ? -1 : 0;
- 	      break;
- 	    }
- 	  break;
- 
- 	case 14:
- 	  /* Where to place the profiling data file.  */
 diff --git a/sysdeps/generic/ldsodefs.h b/sysdeps/generic/ldsodefs.h
-index 0ea2786..7786212 100644
+index aab7245e93..aced9be1fd 100644
 --- a/sysdeps/generic/ldsodefs.h
 +++ b/sysdeps/generic/ldsodefs.h
-@@ -974,21 +974,21 @@ extern void _dl_sort_maps (struct link_map **maps, unsigned int nmaps,
- extern void _dl_debug_state (void);
- rtld_hidden_proto (_dl_debug_state)
- 
- /* Initialize `struct r_debug' if it has not already been done.  The
-    argument is the run-time load address of the dynamic linker, to be put
-    in the `r_ldbase' member.  Returns the address of the structure.  */
- extern struct r_debug *_dl_debug_initialize (ElfW(Addr) ldbase, Lmid_t ns)
-      attribute_hidden;
- 
- /* Initialize the basic data structure for the search paths.  */
--extern void _dl_init_paths (const char *library_path) attribute_hidden;
-+extern void _dl_init_paths (const char *library_path, const char *fallback_path) attribute_hidden;
- 
- /* Gather the information needed to install the profiling tables and start
-    the timers.  */
- extern void _dl_start_profile (void) attribute_hidden;
- 
- /* The actual functions used to keep book on the calls.  */
- extern void _dl_mcount (ElfW(Addr) frompc, ElfW(Addr) selfpc);
- rtld_hidden_proto (_dl_mcount)
- 
- /* This function is simply a wrapper around the _dl_mcount function
+@@ -1061,6 +1061,7 @@ extern struct r_debug *_dl_debug_initialize (ElfW(Addr) ldbase, Lmid_t ns)
+    search.  GLIBC_HWCAPS_MASK is used to filter the built-in
+    subdirectories if not NULL.  */
+ extern void _dl_init_paths (const char *library_path, const char *source,
++			    const char *fallback_path, const char *fallback_source,
+ 			    const char *glibc_hwcaps_prepend,
+ 			    const char *glibc_hwcaps_mask)
+   attribute_hidden;
 diff --git a/sysdeps/generic/unsecvars.h b/sysdeps/generic/unsecvars.h
-index 5ea8a4a..0d01562 100644
+index 5ea8a4a259..0d01562bee 100644
 --- a/sysdeps/generic/unsecvars.h
 +++ b/sysdeps/generic/unsecvars.h
-@@ -11,20 +11,21 @@
-   "GCONV_PATH\0"							      \
-   "GETCONF_DIR\0"							      \
-   GLIBC_TUNABLES_ENVVAR							      \
-   "HOSTALIASES\0"							      \
-   "LD_AUDIT\0"								      \
-   "LD_DEBUG\0"								      \
-   "LD_DEBUG_OUTPUT\0"							      \
+@@ -18,6 +18,7 @@
    "LD_DYNAMIC_WEAK\0"							      \
    "LD_HWCAP_MASK\0"							      \
    "LD_LIBRARY_PATH\0"							      \
@@ -338,10 +227,3 @@ index 5ea8a4a..0d01562 100644
    "LD_ORIGIN_PATH\0"							      \
    "LD_PRELOAD\0"							      \
    "LD_PROFILE\0"							      \
-   "LD_SHOW_AUXV\0"							      \
-   "LD_USE_LOAD_BIAS\0"							      \
-   "LOCALDOMAIN\0"							      \
-   "LOCPATH\0"								      \
-   "MALLOC_TRACE\0"							      \
-   "NIS_PATH\0"								      \
-   "NLSPATH\0"								      \
