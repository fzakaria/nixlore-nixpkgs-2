From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/security/wrappers: read exe name from the end of the wrapper executable
Date: Wed, 16 Nov 2022 18:56:31 +0000
Message-ID: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
In-Reply-To: <201536@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536/commits/c01df3508556df62acf2ef5392a8cf82216f8ada
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix |  22 ++--
 nixos/modules/security/wrappers/wrapper.c   | 137 ++++++++++++++++----
 nixos/modules/security/wrappers/wrapper.nix |  17 ++-
 3 files changed, 137 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index cbc08937d2b6..370232294821 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -5,9 +5,7 @@ let
 
   parentWrapperDir = dirOf wrapperDir;
 
-  securityWrapper = sourceProg : pkgs.callPackage ./wrapper.nix {
-    inherit sourceProg;
-  };
+  securityWrapper = pkgs.callPackage ./wrapper.nix {};
 
   fileModeType =
     let
@@ -41,7 +39,7 @@ let
       };
     options.permissions = lib.mkOption
       { type = fileModeType;
-        default  = "u+rx,g+x,o+x";
+        default  = "u+x,g+x,o+x";
         example = "a+rx";
         description = lib.mdDoc ''
           The permissions of the wrapper program. The format is that of a
@@ -91,7 +89,10 @@ let
     , ...
     }:
     ''
-      cp ${securityWrapper source}/bin/security-wrapper "$wrapperDir/${program}"
+      cp ${securityWrapper}/bin/nixos-security-wrapper "$wrapperDir/${program}"
+      # nixos-security-wrapper reads the path to the program at the end of its ELF
+      # structure, allowing to re-use the same binary without recompiling it.
+      echo -n "${source}" >> "$wrapperDir/${program}"
 
       # Prevent races
       chmod 0000 "$wrapperDir/${program}"
@@ -102,8 +103,8 @@ let
       # its file into the Ambient set.
       ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" "$wrapperDir/${program}"
 
-      # Set the executable bit
-      chmod ${permissions} "$wrapperDir/${program}"
+      # Set the executable bit and make it readable
+      chmod ${permissions},u+r,g+r,o+r "$wrapperDir/${program}"
     '';
 
   ###### Activation script for the setuid wrappers
@@ -118,13 +119,16 @@ let
     , ...
     }:
     ''
-      cp ${securityWrapper source}/bin/security-wrapper "$wrapperDir/${program}"
+      cp ${securityWrapper}/bin/nixos-security-wrapper "$wrapperDir/${program}"
+      # nixos-security-wrapper reads the path to the program at the end of its ELF
+      # structure, allowing to re-use the same binary without recompiling it.
+      echo -n "${source}" >> "$wrapperDir/${program}"
 
       # Prevent races
       chmod 0000 "$wrapperDir/${program}"
       chown ${owner}:${group} "$wrapperDir/${program}"
 
-      chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" "$wrapperDir/${program}"
+      chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions},u+r,g+r,o+r" "$wrapperDir/${program}"
     '';
 
   mkWrappedPrograms =
diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index 522aaef612b4..91b9df86bebd 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -15,18 +15,16 @@
 #include <stdint.h>
 #include <syscall.h>
 #include <byteswap.h>
+#include <elf.h>
 
-#ifndef SOURCE_PROG
-#error SOURCE_PROG should be defined via preprocessor commandline
-#endif
-
-#define ASSERT(expr) ((expr) ? (void) 0 : assert_failure(#expr))
 
 extern char **environ;
 
 // Wrapper debug variable name
 static char *wrapper_debug = "WRAPPER_DEBUG";
 
+#define LOG_PREFIX "nixos-setuid-wrapper: "
+
 #define CAP_SETPCAP 8
 
 #if __BYTE_ORDER == __BIG_ENDIAN
@@ -35,23 +33,25 @@ static char *wrapper_debug = "WRAPPER_DEBUG";
 #define LE32_TO_H(x) (x)
 #endif
 
-static noreturn void assert_failure(const char *assertion) {
-    fprintf(stderr, "Assertion `%s` in NixOS's wrapper.c failed.\n", assertion);
-    fflush(stderr);
-    abort();
-}
+#if ELF_HEADER_SIZE == 32
+typedef Elf32_Ehdr Ehdr;
+#elif ELF_HEADER_SIZE == 64
+typedef Elf64_Ehdr Ehdr;
+#else
+#error unsupported ELF_HEADER_SIZE
+#endif
 
 int get_last_cap(unsigned *last_cap) {
     FILE* file = fopen("/proc/sys/kernel/cap_last_cap", "r");
     if (file == NULL) {
         int saved_errno = errno;
-        fprintf(stderr, "failed to open /proc/sys/kernel/cap_last_cap: %s\n", strerror(errno));
+        perror(LOG_PREFIX "failed to open /proc/sys/kernel/cap_last_cap\n");
         return -saved_errno;
     }
     int res = fscanf(file, "%u", last_cap);
     if (res == EOF) {
         int saved_errno = errno;
-        fprintf(stderr, "could not read number from /proc/sys/kernel/cap_last_cap: %s\n", strerror(errno));
+        perror(LOG_PREFIX "could not read number from /proc/sys/kernel/cap_last_cap: %s\n");
         return -saved_errno;
     }
     fclose(file);
@@ -61,16 +61,17 @@ int get_last_cap(unsigned *last_cap) {
 // Given the path to this program, fetch its configured capability set
 // (as set by `setcap ... /path/to/file`) and raise those capabilities
 // into the Ambient set.
-static int make_caps_ambient(const char *self_path) {
+static int make_caps_ambient(int exe_fd) {
     struct vfs_ns_cap_data data = {};
-    int r = getxattr(self_path, "security.capability", &data, sizeof(data));
+
+    int r = fgetxattr(exe_fd, "security.capability", &data, sizeof(data));
 
     if (r < 0) {
         if (errno == ENODATA) {
             // no capabilities set
             return 0;
         }
-        fprintf(stderr, "cannot get capabilities for %s: %s", self_path, strerror(errno));
+        fprintf(stderr, LOG_PREFIX "cannot get capabilities for wrapper: %s", strerror(errno));
         return 1;
     }
 
@@ -85,7 +86,7 @@ static int make_caps_ambient(const char *self_path) {
             size = VFS_CAP_U32_3;
             break;
         default:
-            fprintf(stderr, "BUG! Unsupported capability version 0x%x on %s. Report to NixOS bugtracker\n", version, self_path);
+            fprintf(stderr, LOG_PREFIX "BUG! Unsupported capability version 0x%x on wrapper. Report to NixOS bugtracker\n", version);
             return 1;
     }
 
@@ -102,7 +103,7 @@ static int make_caps_ambient(const char *self_path) {
     }
 
     if (syscall(SYS_capset, &header, &user_data) < 0) {
-        fprintf(stderr, "failed to inherit capabilities: %s", strerror(errno));
+        fprintf(stderr, LOG_PREFIX "failed to inherit capabilities: %s", strerror(errno));
         return 1;
     }
     unsigned last_cap;
@@ -125,36 +126,120 @@ static int make_caps_ambient(const char *self_path) {
         // though???? I'm preferring a strict vs. loose policy here.
         if (cap == CAP_SETPCAP) {
             if(getenv(wrapper_debug)) {
-                fprintf(stderr, "cap_setpcap in set, skipping it\n");
+                fprintf(stderr, LOG_PREFIX "cap_setpcap in set, skipping it\n");
             }
             continue;
         }
         if (prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_RAISE, (unsigned long) cap, 0, 0)) {
-            fprintf(stderr, "cannot raise the capability %d into the ambient set: %s\n", cap, strerror(errno));
+            fprintf(stderr, LOG_PREFIX "cannot raise the capability %d into the ambient set: %s\n", cap, strerror(errno));
             return 1;
         }
         if (getenv(wrapper_debug)) {
-            fprintf(stderr, "raised %d into the ambient capability set\n", cap);
+            fprintf(stderr, LOG_PREFIX "raised %d into the ambient capability set\n", cap);
         }
     }
 
     return 0;
 }
 
+ssize_t get_file_size(int exe_fd) {
+  struct stat s;
+
+  if (fstat(exe_fd, &s) == -1) {
+    fprintf(stderr, LOG_PREFIX "failed to stat file /proc/self/exe: %s\n", strerror(errno));
+    return -1;
+  }
+
+  return s.st_size;
+}
+
+int pread_all(int fd, void* buf, size_t size, off_t offset) {
+    for (;;) {
+        ssize_t nread = pread(fd, buf, size, offset);
+        if (nread > 0) {
+            if (nread != size) {
+              fprintf(stderr, LOG_PREFIX "short read on /proc/self/exe: expected: %zu, got: %zd\n", size, nread);
+              return -1;
+            }
+            return 0;
+        }
+        if (errno != EINTR) {
+            perror(LOG_PREFIX "failed to read /proc/self/exe");
+            return -1;
+        }
+    }
+}
+
+ssize_t get_elf_size(int exe_fd) {
+  Ehdr elf_header;
+  if (pread_all(exe_fd, &elf_header, sizeof(Ehdr), 0) == -1) {
+      return -1;
+  };
+
+  return elf_header.e_shoff + (elf_header.e_shnum * elf_header.e_shentsize);
+}
+
+// Reads the program name from the end of the ELF structure. We assume that the
+// program name was appended to the program using `echo -n`.
+char* get_progname(int exe_fd) {
+    ssize_t file_size = get_file_size(exe_fd);
+    if (file_size < 0) {
+        return NULL;
+    }
+
+    ssize_t elf_size = get_elf_size(exe_fd);
+    if (elf_size < 0) {
+        return NULL;
+    }
+
+    if (elf_size > file_size) {
+        fprintf(stderr, LOG_PREFIX "ELF size of /proc/self/exe is larger than file size!?\n");
+        return NULL;
+    }
+
+    if (elf_size == file_size) {
+        fprintf(stderr, LOG_PREFIX "no extra bytes found for target program name found in security wrapper, did you forget to concat it?\n");
+        return NULL;
+    }
+
+    char *prog_name = calloc(file_size - elf_size, 1);
+    if (!prog_name) {
+        perror(LOG_PREFIX "cannot allocate memory for prog_name");
+        return NULL;
+    }
+
+    if (pread_all(exe_fd, prog_name, file_size - elf_size, elf_size) == -1) {
+        free(prog_name);
+        return NULL;
+    };
+
+    return prog_name;
+}
+
 int main(int argc, char **argv) {
-    ASSERT(argc >= 1);
+    int exe_fd = open("/proc/self/exe", O_CLOEXEC);
+    if (exe_fd < 0) {
+        perror(LOG_PREFIX "cannot open /proc/self/exe");
+        return 1;
+    }
+
+    char *prog_name = get_progname(exe_fd);
+    if (!prog_name) {
+        return 1;
+    }
 
     // Read the capabilities set on the wrapper and raise them in to
     // the ambient set so the program we're wrapping receives the
     // capabilities too!
-    if (make_caps_ambient("/proc/self/exe") != 0) {
+    if (make_caps_ambient(exe_fd) != 0) {
+        free(prog_name);
         return 1;
     }
 
-    execve(SOURCE_PROG, argv, environ);
-    
-    fprintf(stderr, "%s: cannot run `%s': %s\n",
-        argv[0], SOURCE_PROG, strerror(errno));
+    execve(prog_name, argv, environ);
+
+    fprintf(stderr, LOG_PREFIX "cannot execute `%s': %s\n", prog_name, strerror(errno));
+    free(prog_name);
 
     return 1;
 }
diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index aec43412404e..268380e42f9d 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -1,21 +1,30 @@
-{ stdenv, linuxHeaders, sourceProg, debug ? false }:
+{ stdenv, linuxHeaders, debug ? false }:
 # For testing:
 # $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { parentWrapperDir = "/run/wrappers"; debug = true; }'
+
+let
+  elfHeaderSize = if stdenv.is64bit then
+                    "64"
+                  else if stdenv.is32bit then
+                    "32"
+                  else throw "unknown elf header size";
+in
 stdenv.mkDerivation {
-  name = "security-wrapper";
+  name = "nixos-security-wrapper";
   buildInputs = [ linuxHeaders ];
   dontUnpack = true;
   hardeningEnable = [ "pie" ];
   CFLAGS = [
-    ''-DSOURCE_PROG="${sourceProg}"''
+    ''-DELF_HEADER_SIZE=${elfHeaderSize}''
   ] ++ (if debug then [
     "-Werror" "-Og" "-g"
   ] else [
     "-Wall" "-O2"
   ]);
   dontStrip = debug;
+
   installPhase = ''
     mkdir -p $out/bin
-    $CC $CFLAGS ${./wrapper.c} -o $out/bin/security-wrapper
+    $CC $CFLAGS ${./wrapper.c} -o $out/bin/nixos-security-wrapper
   '';
 }
