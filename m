From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 02:37:31 +0000
Message-ID: <148235.patch.461dd5dcaa1d@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235/commits/461dd5dcaa1dc0dd10617bb8d69fbb049d801628
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow one to bundle extensions as part of a custom vscode derivation.
This should leave room for user to dynamically experiment / install
extensions while running on a solid based with good nixos integration.

 -  A 'libredirect-self' attempt at avoidinging the huge electron copy.
 -  Robustify 'vscode' binaries in the event of multiple glibc version
    by forcing glibc's addition as rpath.
---
 pkgs/applications/editors/vscode/generic.nix  |   3 +-
 .../editors/vscode/with-system-extensions.nix | 151 ++++++++++++++++++
 .../libredirect-self/default.nix              |  89 +++++++++++
 .../libredirect-self/libredirect-self.c       | 117 ++++++++++++++
 pkgs/build-support/libredirect-self/test.c    |  83 ++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 6 files changed, 445 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/vscode/with-system-extensions.nix
 create mode 100644 pkgs/build-support/libredirect-self/default.nix
 create mode 100644 pkgs/build-support/libredirect-self/libredirect-self.c
 create mode 100644 pkgs/build-support/libredirect-self/test.c

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 8924b669c4a8..ce34f6e4d073 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -71,7 +71,8 @@ let
     buildInputs = [ libsecret libXScrnSaver libxshmfence ]
       ++ lib.optionals (!stdenv.isDarwin) ([ gtk2 at-spi2-atk ] ++ atomEnv.packages);
 
-    runtimeDependencies = lib.optional (stdenv.isLinux) [ (lib.getLib systemd) fontconfig.lib libdbusmenu ];
+    runtimeDependencies = [ stdenv.cc.libc ]
+     ++ lib.optional (stdenv.isLinux) [ (lib.getLib systemd) fontconfig.lib libdbusmenu ];
 
     nativeBuildInputs = [unzip] ++ lib.optionals (!stdenv.isDarwin) [ autoPatchelfHook wrapGAppsHook ];
 
diff --git a/pkgs/applications/editors/vscode/with-system-extensions.nix b/pkgs/applications/editors/vscode/with-system-extensions.nix
new file mode 100644
index 000000000000..f3cb28e8033e
--- /dev/null
+++ b/pkgs/applications/editors/vscode/with-system-extensions.nix
@@ -0,0 +1,151 @@
+{ lib, stdenv, runCommand, buildEnv, vscode, makeWrapper, libredirect-self
+, vscodeExtensions ? [] }:
+
+/*
+  ```bash
+  $ nix-shell -I nixpkgs=. -E 'with (import <nixpkgs> {}); vscode-with-system-extensions.override {vscodeExtensions = with vscode-extensions; [bbenoist.nix]; }'
+  $ rm -rf "$PWD/build" &&  out="$PWD/build" genericBuild
+  ```
+
+  ```bash
+  $ nix-build -I nixpkgs=. -E 'with (import <nixpkgs> {}); vscode-with-system-extensions.override {vscodeExtensions = with vscode-extensions; [bbenoist.nix ms-vsliveshare.vsliveshare]; }'
+  ```
+*/
+
+let
+  inherit (vscode) executableName longName;
+  wrappedPkgVersion = lib.getVersion vscode;
+  wrappedPkgName = lib.removeSuffix "-${wrappedPkgVersion}" vscode.name;
+
+  combinedExtensionsDrv = buildEnv {
+    name = "vscode-extensions";
+    paths = vscodeExtensions;
+  };
+
+in
+
+# When no extensions are requested, we simply redirect to the original
+# non-wrapped vscode executable.
+runCommand "${wrappedPkgName}-with-system-extensions-${wrappedPkgVersion}" {
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ vscode ];
+  dontPatchELF = true;
+  dontStrip = true;
+  meta = vscode.meta;
+} ''
+  symlink_reinstall_as_real_copy() {
+    declare sl_f="''${1?}"
+    if ! [[ -L "$sl_f" ]]; then
+      1>&2 printf -- "ERROR: Won't reinstall '%s'." "$sl_f"
+      1>&2 printf -- " -> Not a symlink."
+    fi
+    declare in_f
+    in_f="$(realpath "$sl_f")";
+    unlink "$sl_f"
+    cp "$in_f" "$sl_f"
+  }
+
+  symlink_reinstall_as_real_mut_dir() {
+    declare sl_f="''${1?}"
+    if ! [[ -L "$sl_f" ]]; then
+      1>&2 printf -- "ERROR: Won't reinstall '%s'." "$sl_f"
+      1>&2 printf -- " -> Not a symlink."
+    fi
+    declare in_f
+    in_f="$(realpath "$sl_f")";
+    unlink "$sl_f"
+    cp -r "$in_f" "$sl_f"
+    chmod -R u+w "$sl_f"
+  }
+
+  symlinks_expand_dir() {
+    declare curr_dir="''${1?}"
+    if ! [[ -L "$curr_dir" ]]; then
+      1>&2 printf -- "ERROR: Cannot expand '%s'." "$curr_dir"
+      1>&2 printf -- " -> Not a symlink."
+    fi
+    declare in_dir
+    in_dir="$(realpath "$curr_dir")"
+
+    unlink "$curr_dir"
+    mkdir -p "$curr_dir"
+
+    declare f
+    declare bn
+    for f in $(find "$in_dir" -mindepth 1 -maxdepth 1); do
+      bn="$(basename "$f")"
+      ln -sT "$f" "$curr_dir/$bn"
+    done
+  }
+
+  symlinks_expand_from_dir_to_sub_dirs() {
+    declare start_dir="''${1?}"
+    shift 1
+
+    declare curr_dir="$start_dir"
+    symlinks_expand_dir "$curr_dir"
+
+    declare seg_to_ext_dir=( "$@" )
+    for s in "''${seg_to_ext_dir[@]}"; do
+      curr_dir="$curr_dir/$s"
+      symlinks_expand_dir "$curr_dir"
+    done
+  }
+
+  mkdir -p "$out"
+  ln -sT "${vscode}/lib" "$out/lib"
+
+  symlinks_expand_from_dir_to_sub_dirs "$out/lib" "vscode" "resources" "app" "extensions"
+
+  declare in_ext_dir="${combinedExtensionsDrv}/share/vscode/extensions"
+
+  if [[ -e "$in_ext_dir" ]]; then
+    for f in $(find "${combinedExtensionsDrv}/share/vscode/extensions" -mindepth 1 -maxdepth 1); do
+      bn="$(basename "$f")";
+      out_f="$out/lib/vscode/resources/app/extensions/$bn"
+      if [[ -e "$out_f" ]]; then
+        # 1>&2 printf -- "ERROR: System extension '%s' already exist." "$out_f"
+        # 1>&2 printf -- " -> Not allowed to be replaced by '%s'." "$f"
+        # false
+
+        # Silently replace existing system package with extension.
+        unlink "$out_f"
+      fi
+      ln -sT "$f" "$out_f"
+    done
+  fi
+
+  # Works fine. This seems to be required not to use symlinks.
+  symlink_reinstall_as_real_mut_dir "$out/lib/vscode/resources/app/out"
+
+  # Workaround awaiting <https://github.com/electron/electron/issues/31121>.
+  # It the current time, it is impossible to share an electron binary
+  # between 2 apps.
+  # TODO: Avoid this copy by using a 'LD_PRELOAD' trick. Launching
+  # with 'strace', I can see the following query for the current
+  # executable:
+  # 'readlink("/proc/self/exe", "/home/rgauthier/dev/nixpkgs_latest/build/lib/vscode/code", 4096) = 56'.
+  # Example at 'pkgs/build-support/libredirect/libredirect.c'.
+  symlink_reinstall_as_real_copy "$out/lib/vscode/code"
+
+
+  # TODO: Investigate. Causes trouble.
+  # declare code_exe="$out/lib/vscode/code"
+  # declare real_code_exe="$(realpath "$code_exe")"
+  # unlink "$code_exe"
+  # makeWrapper \
+  #   "$real_code_exe" \
+  #   "$code_exe" \
+  #   --set NIX_SELF_REDIRECTS "''${real_code_exe}=''${code_exe}" \
+  #   --set LD_PRELOAD "${libredirect-self}/lib/libredirect-self.so"
+
+  ln -sT "${vscode}/share" "$out/share"
+
+  mkdir -p "$out/bin"
+  for f in $(find "${vscode}/bin" -mindepth 1 -maxdepth 1); do
+    bn="$(basename "$f")"
+    out_f="$out/bin/$bn"
+    install "$f" "$out_f"
+    substituteInPlace "$out_f" --replace "${vscode}" "$out"
+  done
+''
diff --git a/pkgs/build-support/libredirect-self/default.nix b/pkgs/build-support/libredirect-self/default.nix
new file mode 100644
index 000000000000..4a1ae67f298e
--- /dev/null
+++ b/pkgs/build-support/libredirect-self/default.nix
@@ -0,0 +1,89 @@
+{ stdenv, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "libredirect-self";
+  version = "0";
+
+  unpackPhase = ''
+    cp ${./libredirect-self.c} libredirect-self.c
+    cp ${./test.c} test.c
+  '';
+
+  libName = "libredirect-self" + stdenv.targetPlatform.extensions.sharedLibrary;
+
+  outputs = ["out" "hook"];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
+      ${lib.optionalString stdenv.isDarwin "-Wl,-install_name,$out/lib/$libName"} \
+      -o "$libName" \
+      libredirect-self.c
+
+    if [ -n "$doInstallCheck" ]; then
+      $CC -Wall -std=c99 -O3 test.c -o test
+    fi
+
+    runHook postBuild
+  '';
+
+  # We want to retain debugging info to be able to use GDB on libredirect-self.so
+  # to more easily investigate which function overrides are missing or why
+  # existing ones do not have the intended effect.
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD "$libName" "$out/lib/$libName"
+
+    # Provide a setup hook that injects our library into every process.
+    mkdir -p "$hook/nix-support"
+    cat <<SETUP_HOOK > "$hook/nix-support/setup-hook"
+    ${if stdenv.isDarwin then ''
+    export DYLD_INSERT_LIBRARIES="$out/lib/$libName"
+    '' else ''
+    export LD_PRELOAD="$out/lib/$libName"
+    ''}
+    SETUP_HOOK
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    (
+      source "$hook/nix-support/setup-hook"
+
+      declare ori_self_exe="$PWD/test"
+      export NIX_TEST_ORI_SELF_EXE="$ori_self_exe"
+
+      # Changed case.
+      NIX_TEST_EXP_SELF_EXE="/foo/bar/test" \
+      NIX_SELF_REDIRECTS="''${ori_self_exe}=/foo/bar/test" \
+        ./test
+
+      # Unchanged case no preload.
+      NIX_TEST_EXP_SELF_EXE="$ori_self_exe" \
+        ./test
+
+      # Unchanged case with preload.
+      NIX_TEST_EXP_SELF_EXE="$ori_self_exe" \
+      NIX_SELF_REDIRECTS="''${ori_self_exe}-does-not-exist=/foo/bar/test" \
+        ./test
+    )
+  '';
+
+  meta = with lib; {
+    platforms = platforms.unix;
+    description = "An LD_PRELOAD library to change perceived '/proc/self/exe'";
+    longDescription = ''
+      libredirect-self is an LD_PRELOAD library to change the '/proc/self/exe'
+      value (linux) observed by running executables of the process based on the value
+      of $NIX_SELF_REDIRECTS, a colon-separated list of path prefixes to be rewritten,
+      e.g. "/ori/a=/new/a:/ori/b=/new/b".
+    '';
+  };
+}
diff --git a/pkgs/build-support/libredirect-self/libredirect-self.c b/pkgs/build-support/libredirect-self/libredirect-self.c
new file mode 100644
index 000000000000..d9683c780efb
--- /dev/null
+++ b/pkgs/build-support/libredirect-self/libredirect-self.c
@@ -0,0 +1,117 @@
+#define _GNU_SOURCE
+#include <stdio.h>
+#include <stdarg.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <dlfcn.h>
+#include <sys/types.h>
+#include <sys/stat.h>
+#include <sys/param.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <string.h>
+#include <spawn.h>
+#include <dirent.h>
+
+#define MAX_REDIRECTS 128
+
+#ifdef __APPLE__
+  struct dyld_interpose {
+    const void * replacement;
+    const void * replacee;
+  };
+  #define WRAPPER(ret, name) static ret _libredirect_self_wrapper_##name
+  #define LOOKUP_REAL(name) &name
+  #define WRAPPER_DEF(name) \
+    __attribute__((used)) static struct dyld_interpose _libredirect_self_interpose_##name \
+      __attribute__((section("__DATA,__interpose"))) = { &_libredirect_self_wrapper_##name, &name };
+#else
+  #define WRAPPER(ret, name) ret name
+  #define LOOKUP_REAL(name) dlsym(RTLD_NEXT, #name)
+  #define WRAPPER_DEF(name)
+#endif
+
+static int nrRedirects = 0;
+static char * from[MAX_REDIRECTS];
+static char * to[MAX_REDIRECTS];
+
+static int isInitialized = 0;
+
+// FIXME: might run too late.
+static void init() __attribute__((constructor));
+
+static void init()
+{
+    if (isInitialized) return;
+
+    char * spec = getenv("NIX_SELF_REDIRECTS");
+    if (!spec) return;
+
+    // Ensure we only run this code once.
+    // We do not do `unsetenv("NIX_SELF_REDIRECTS")` to ensure that redirects
+    // also get initialized for subprocesses.
+    isInitialized = 1;
+
+    char * spec2 = malloc(strlen(spec) + 1);
+    strcpy(spec2, spec);
+
+    char * pos = spec2, * eq;
+    while ((eq = strchr(pos, '='))) {
+        *eq = 0;
+        from[nrRedirects] = pos;
+        pos = eq + 1;
+        to[nrRedirects] = pos;
+        nrRedirects++;
+        if (nrRedirects == MAX_REDIRECTS) break;
+        char * end = strchr(pos, ':');
+        if (!end) break;
+        *end = 0;
+        pos = end + 1;
+    }
+
+}
+
+static size_t rewrite_to_out_arg(
+    const char * path_buf, size_t path_bufsize, char * buf, size_t bufsize)
+{
+    const int redirect_count = (path_buf == NULL) ? 0 : nrRedirects;
+    int cp_len;
+
+    for (int n = 0; n < redirect_count; ++n) {
+        const size_t len = strlen(from[n]);
+        if (strncmp(path_buf, from[n], MIN(path_bufsize, len)) != 0) continue;
+
+        cp_len = snprintf(buf, bufsize, "%s%s", to[n], path_buf + len);
+        if (0 > cp_len) abort();
+        return cp_len;
+    }
+
+    cp_len = snprintf(buf, MIN(path_bufsize, bufsize), "%s", path_buf);
+    if (0 > cp_len) abort();
+    return cp_len;
+}
+
+WRAPPER(ssize_t, readlink)(const char * path, char * buf, size_t bufsize)
+{
+    int (*readlink_real) (const char *, char *, size_t) = LOOKUP_REAL(readlink);
+
+    const char* self_exe_symlink_path = "/proc/self/exe";
+    int len = strlen(self_exe_symlink_path);
+    // TODO: What would it be on OSX?
+    if (strncmp(path, self_exe_symlink_path, len) != 0)
+    {
+        // Nothing special to do, simply forward to real.
+        return readlink_real(path, buf, bufsize);
+    }
+
+    char temp_buf[PATH_MAX];
+    ssize_t result = readlink_real(path, temp_buf, PATH_MAX);
+    if (result < 0) {
+        return result;
+    }
+    return rewrite_to_out_arg(temp_buf, PATH_MAX, buf, bufsize);
+}
+WRAPPER_DEF(readlink)
+
+// TODO: Should we handle this as well?
+// ssize_t readlinkat(int dirfd, const char *path, char *buf, size_t bufsiz); /* flags=AT_SYMLINK_NOFOLLOW */
diff --git a/pkgs/build-support/libredirect-self/test.c b/pkgs/build-support/libredirect-self/test.c
new file mode 100644
index 000000000000..481771e20258
--- /dev/null
+++ b/pkgs/build-support/libredirect-self/test.c
@@ -0,0 +1,83 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <string.h>
+#include <limits.h>
+
+#include <sys/types.h>
+
+static const char* _getenv_or_abort(const char* envvar_name) {
+    const char* out = getenv(envvar_name);
+    if (!out) {
+        fprintf(stderr, "Environment variable '%s' was not found.\n", envvar_name);
+        abort();
+    }
+    return out;
+}
+
+static void test_readlink_proc_self_exe(void) {
+    const char* exp_exe_path = _getenv_or_abort("NIX_TEST_EXP_SELF_EXE");
+    const int exp_exe_path_len = strlen(exp_exe_path);
+    const ssize_t exp_ret = exp_exe_path_len;
+
+    char act_link_path[PATH_MAX];
+    memset(act_link_path, 0, sizeof(act_link_path));
+
+    const ssize_t ret = readlink("/proc/self/exe", act_link_path, PATH_MAX);
+
+    assert(ret == exp_ret);
+    assert(strncmp(act_link_path, exp_exe_path, exp_exe_path_len) == 0);
+}
+
+static void test_readlink_other_link_exist(void) {
+    const char* exp_exe_path = _getenv_or_abort("PWD");
+    const int exp_exe_path_len = strlen(exp_exe_path);
+    const ssize_t exp_ret = exp_exe_path_len;
+
+    char act_link_path[PATH_MAX];
+    memset(act_link_path, 0, sizeof(act_link_path));
+
+    const ssize_t ret = readlink("/proc/self/cwd", act_link_path, PATH_MAX);
+
+    assert(ret == exp_ret);
+    assert(strncmp(act_link_path, exp_exe_path, exp_exe_path_len) == 0);
+}
+
+static void test_readlink_other_file_does_not_exist(void) {
+    const char* exp_exe_path = "";
+    const int exp_exe_path_len = strlen(exp_exe_path);
+    const ssize_t exp_ret = -1;
+
+    char act_link_path[PATH_MAX];
+    memset(act_link_path, 0, sizeof(act_link_path));
+
+    const ssize_t ret = readlink("/proc/self/does-not-exists", act_link_path, PATH_MAX);
+
+    assert(ret == exp_ret);
+    assert(strncmp(act_link_path, exp_exe_path, exp_exe_path_len) == 0);
+}
+
+static void test_readlink_other_file_not_a_link(void) {
+    const char* exp_exe_path = "";
+    const int exp_exe_path_len = strlen(exp_exe_path);
+    const ssize_t exp_ret = -1;
+
+    char act_link_path[PATH_MAX];
+    memset(act_link_path, 0, sizeof(act_link_path));
+
+    const ssize_t ret = readlink("/proc/self/status", act_link_path, PATH_MAX);
+
+    assert(ret == exp_ret);
+    assert(strncmp(act_link_path, exp_exe_path, exp_exe_path_len) == 0);
+}
+
+int main(int argc, char *argv[])
+{
+    test_readlink_proc_self_exe();
+    test_readlink_other_link_exist();
+    test_readlink_other_file_does_not_exist();
+    test_readlink_other_file_not_a_link();
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de0fe8f020fd..41e8d59ad60c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -663,6 +663,8 @@ with pkgs;
 
   libredirect = callPackage ../build-support/libredirect { };
 
+  libredirect-self = callPackage ../build-support/libredirect-self { };
+
   madonctl = callPackage ../applications/misc/madonctl { };
 
   maelstrom = callPackage ../games/maelstrom { };
@@ -28996,6 +28998,7 @@ with pkgs;
   vscode-fhsWithPackages = vscode.fhsWithPackages;
 
   vscode-with-extensions = callPackage ../applications/editors/vscode/with-extensions.nix {};
+  vscode-with-system-extensions = callPackage ../applications/editors/vscode/with-system-extensions.nix {};
 
   vscode-utils = callPackage ../misc/vscode-extensions/vscode-utils.nix {};
 
