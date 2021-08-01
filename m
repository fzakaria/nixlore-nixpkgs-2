From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] WIP improve compiler, get farther with libgcc
Date: Sun, 01 Aug 2021 18:21:18 +0000
Message-ID: <132343.patch.3381374d4cf2@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/3381374d4cf24052473456c2bd3f25c787efbc39
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-ng/11/gcc/default.nix       |  23 +-
 .../gcc-ng/11/gcc/find-prefixed-progs.patch   | 213 ++++++++++++++++++
 .../compilers/gcc-ng/11/libgcc/default.nix    |   1 +
 3 files changed, 235 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc-ng/11/gcc/find-prefixed-progs.patch

diff --git a/pkgs/development/compilers/gcc-ng/11/gcc/default.nix b/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
index e05c18b338d0..e023c1ee44a1 100644
--- a/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
@@ -22,6 +22,7 @@
 , zlib ? null
 , name ? "gcc"
 , gnused ? null
+, nonRelease ? false, flex ? null, bison ? null # Convenience for working on GCC
 , buildPackages
 }:
 
@@ -34,23 +35,28 @@ assert stdenv.hostPlatform.isDarwin -> gnused != null;
 # The go frontend is written in c++
 assert langGo -> langCC;
 
+# The source tree has less pregenerated code
+assert nonRelease -> flex != null && bison != null;
+
 # profiledCompiler builds inject non-determinism in one of the compilation stages.
 # If turned on, we can't provide reproducible builds anymore
 assert reproducibleBuild -> profiledCompiler == false;
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+
+  targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
 in
 
 stdenv.mkDerivation ({
-  pname = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-"
-    + name;
+  pname = targetPrefix + name;
   inherit version;
 
   src = gcc_src;
 
   patches = [
     ../../../gcc/no-sys-dirs.patch
+    ./find-prefixed-progs.patch
   ] ++ lib.optional langFortran ../../gcc/gfortran-driving.patch
     ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
       url = "https://github.com/fxcoudert/gcc/compare/releases/gcc-11.1.0...gcc-11.1.0-arm-20210504.diff";
@@ -63,9 +69,12 @@ stdenv.mkDerivation ({
   # TODO someday avoid target-specific subdirs all over the place and split libs from binaries
   outputs = [ "out" "dev" "man" "info" ];
 
+  strictDeps = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ texinfo which gettext ]
     ++ lib.optional (perl != null) perl
+    ++ lib.optionals nonRelease [ flex bison ]
     ;
 
   buildInputs = [
@@ -131,6 +140,16 @@ stdenv.mkDerivation ({
   configurePlatforms = [ "build" "host" "target" ];
 
   configureFlags = [
+    # Force target prefix. The behavior if `--target` and `--host` are
+    # specified is inconsistent: Sometimes specifying `--target` always causes
+    # a prefix to be generated, sometimes it's only added if the `--host` and
+    # `--target` differ. This means that sometimes there may be a prefix even
+    # though nixpkgs doesn't expect one and sometimes there may be none even
+    # though nixpkgs expects one (since not all information is serialized into
+    # the config attribute). The easiest way out of these problems is to always
+    # set the program prefix, so gcc will conform to our expectations.
+    "--program-prefix=${targetPrefix}"
+
     "--disable-dependency-tracking"
     "--enable-fast-install"
     "--disable-serial-configure"
diff --git a/pkgs/development/compilers/gcc-ng/11/gcc/find-prefixed-progs.patch b/pkgs/development/compilers/gcc-ng/11/gcc/find-prefixed-progs.patch
new file mode 100644
index 000000000000..77d1e7e62c63
--- /dev/null
+++ b/pkgs/development/compilers/gcc-ng/11/gcc/find-prefixed-progs.patch
@@ -0,0 +1,213 @@
+diff --git a/gcc/gcc.c b/gcc/gcc.c
+index 4d790f9dd4a..a99a6bfcba3 100644
+--- a/gcc/gcc.c
++++ b/gcc/gcc.c
+@@ -361,6 +361,7 @@ static void putenv_from_prefixes (const struct path_prefix *, const char *,
+ 				  bool);
+ static int access_check (const char *, int);
+ static char *find_a_file (const struct path_prefix *, const char *, int, bool);
++static char *find_a_program (const char *);
+ static void add_prefix (struct path_prefix *, const char *, const char *,
+ 			int, int, int);
+ static void add_sysrooted_prefix (struct path_prefix *, const char *,
+@@ -1575,6 +1576,11 @@ static const char *machine_suffix = 0;
+ 
+ static const char *just_machine_suffix = 0;
+ 
++/* Prefix to attach to *basename* of commands being searched.
++   This is just `MACHINE-'.  */
++
++static const char *just_machine_prefix = 0;
++
+ /* Adjusted value of GCC_EXEC_PREFIX envvar.  */
+ 
+ static const char *gcc_exec_prefix;
+@@ -3019,15 +3025,6 @@ file_at_path (char *path, void *data)
+   memcpy (path + len, info->name, info->name_len);
+   len += info->name_len;
+ 
+-  /* Some systems have a suffix for executable files.
+-     So try appending that first.  */
+-  if (info->suffix_len)
+-    {
+-      memcpy (path + len, info->suffix, info->suffix_len + 1);
+-      if (access_check (path, info->mode) == 0)
+-	return path;
+-    }
+-
+   path[len] = '\0';
+   if (access_check (path, info->mode) == 0)
+     return path;
+@@ -3046,6 +3043,75 @@ find_a_file (const struct path_prefix *pprefix, const char *name, int mode,
+ {
+   struct file_at_path_info info;
+ 
++  /* Find the filename in question (special case for absolute paths).  */
++
++  if (IS_ABSOLUTE_PATH (name))
++    {
++      if (access (name, mode) == 0)
++	return xstrdup (name);
++
++      return NULL;
++    }
++
++  info.name = name;
++  info.suffix = (mode & X_OK) != 0 ? HOST_EXECUTABLE_SUFFIX : "";
++  info.name_len = strlen (info.name);
++  info.suffix_len = strlen (info.suffix);
++  info.mode = mode;
++
++  return (char*) for_each_path (pprefix, do_multi,
++				info.name_len + info.suffix_len,
++				file_at_path, &info);
++}
++
++/* Callback for find_a_program.  Appends the file name to the directory
++   path. Like file_at_path but tries machine prefix and exe suffix too. */
++
++static void *
++program_at_path (char *path, void *data)
++{
++  /* try first with machine-prefixed name */
++  struct file_at_path_info *info = (struct file_at_path_info *) data;
++  size_t path_len = strlen (path);
++
++  for (auto prefix : { just_machine_prefix, "" })
++    {
++      auto len = path_len;
++
++      auto prefix_len = strlen(prefix);
++      memcpy (path + len, prefix, prefix_len);
++      len += prefix_len;
++
++      memcpy (path + len, info->name, info->name_len);
++      len += info->name_len;
++
++      /* Some systems have a suffix for executable files.
++	 So try appending that first.  */
++      if (info->suffix_len)
++	{
++	  memcpy (path + len, info->suffix, info->suffix_len + 1);
++	  if (access_check (path, info->mode) == 0)
++	    return path;
++	}
++
++      path[len] = '\0';
++      if (access_check (path, info->mode) == 0)
++	return path;
++    }
++
++  return NULL;
++}
++
++/* Specialization of find_a_file for programs that also takes into account
++   configure-specified default programs. */
++
++static char*
++find_a_program (const char *name)
++{
++  const int mode = X_OK;
++
++  /* Do not search if default matches query. */
++
+ #ifdef DEFAULT_ASSEMBLER
+   if (! strcmp (name, "as") && access (DEFAULT_ASSEMBLER, mode) == 0)
+     return xstrdup (DEFAULT_ASSEMBLER);
+@@ -3056,7 +3122,7 @@ find_a_file (const struct path_prefix *pprefix, const char *name, int mode,
+     return xstrdup (DEFAULT_LINKER);
+ #endif
+ 
+-  /* Determine the filename to execute (special case for absolute paths).  */
++  /* Find the filename in question (special case for absolute paths).  */
+ 
+   if (IS_ABSOLUTE_PATH (name))
+     {
+@@ -3066,15 +3132,18 @@ find_a_file (const struct path_prefix *pprefix, const char *name, int mode,
+       return NULL;
+     }
+ 
++  struct file_at_path_info info;
++
+   info.name = name;
+-  info.suffix = (mode & X_OK) != 0 ? HOST_EXECUTABLE_SUFFIX : "";
++  info.suffix = HOST_EXECUTABLE_SUFFIX;
+   info.name_len = strlen (info.name);
+   info.suffix_len = strlen (info.suffix);
+   info.mode = mode;
+ 
+-  return (char*) for_each_path (pprefix, do_multi,
+-				info.name_len + info.suffix_len,
+-				file_at_path, &info);
++  return (char*) for_each_path (
++    &exec_prefixes, false,
++    info.name_len + info.suffix_len + strlen(just_machine_prefix),
++    program_at_path, &info);
+ }
+ 
+ /* Ranking of prefixes in the sort list. -B prefixes are put before
+@@ -3232,8 +3301,7 @@ execute (void)
+ 
+   if (wrapper_string)
+     {
+-      string = find_a_file (&exec_prefixes,
+-			    argbuf[0], X_OK, false);
++      string = find_a_program (argbuf[0]);
+       if (string)
+ 	argbuf[0] = string;
+       insert_wrapper (wrapper_string);
+@@ -3258,7 +3326,7 @@ execute (void)
+ 
+   if (!wrapper_string)
+     {
+-      string = find_a_file (&exec_prefixes, commands[0].prog, X_OK, false);
++      string = find_a_program(commands[0].prog);
+       if (string)
+ 	commands[0].argv[0] = string;
+     }
+@@ -3273,8 +3341,7 @@ execute (void)
+ 	commands[n_commands].prog = argbuf[i + 1];
+ 	commands[n_commands].argv
+ 	  = &(argbuf.address ())[i + 1];
+-	string = find_a_file (&exec_prefixes, commands[n_commands].prog,
+-			      X_OK, false);
++	string = find_a_program(commands[n_commands].prog);
+ 	if (string)
+ 	  commands[n_commands].argv[0] = string;
+ 	n_commands++;
+@@ -8226,6 +8293,7 @@ driver::set_up_specs () const
+   machine_suffix = concat (spec_host_machine, dir_separator_str, spec_version,
+ 			   accel_dir_suffix, dir_separator_str, NULL);
+   just_machine_suffix = concat (spec_machine, dir_separator_str, NULL);
++  just_machine_prefix = concat (spec_machine, "-", NULL);
+ 
+   specs_file = find_a_file (&startfile_prefixes, "specs", R_OK, true);
+   /* Read the specs file unless it is a default one.  */
+@@ -8466,8 +8534,7 @@ driver::maybe_putenv_COLLECT_LTO_WRAPPER () const
+   if (have_c)
+     lto_wrapper_file = NULL;
+   else
+-    lto_wrapper_file = find_a_file (&exec_prefixes, "lto-wrapper",
+-				    X_OK, false);
++    lto_wrapper_file = find_a_program ("lto-wrapper");
+   if (lto_wrapper_file)
+     {
+       lto_wrapper_file = convert_white_space (lto_wrapper_file);
+@@ -8577,7 +8644,7 @@ driver::maybe_print_and_exit () const
+ #endif
+ 	  print_prog_name = concat (print_prog_name, use_ld, NULL);
+ 	}
+-      char *newname = find_a_file (&exec_prefixes, print_prog_name, X_OK, 0);
++      char *newname = find_a_program (print_prog_name);
+       printf ("%s\n", (newname ? newname : print_prog_name));
+       return (0);
+     }
+@@ -8976,7 +9043,7 @@ driver::maybe_run_linker (const char *argv0) const
+ 	  /* We'll use ld if we can't find collect2.  */
+ 	  if (! strcmp (linker_name_spec, "collect2"))
+ 	    {
+-	      char *s = find_a_file (&exec_prefixes, "collect2", X_OK, false);
++	      char *s = find_a_program ("collect2");
+ 	      if (s == NULL)
+ 		set_static_spec_shared (&linker_name_spec, "ld");
+ 	    }
diff --git a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
index cd13180611d1..36f34d808a37 100644
--- a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
 
   strictDeps = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ libiberty ];
 
