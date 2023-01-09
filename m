From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Mon, 09 Jan 2023 17:07:00 +0000
Message-ID: <209753.c1375961855@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1375961855
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This varaint not working:
```diff
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 80ff28c2b1e..3fccbfb3000 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -115,6 +115,9 @@ stdenv.mkDerivation ({
       # Ensure that `__nss_files_fopen` can still be wrapped by `libredirect`.
       sed -i -e '/libc_hidden_def (__nss_files_fopen)/d' nss/nss_files_fopen.c
       sed -i -e '/libc_hidden_proto (__nss_files_fopen)/d' include/nss_files.h
+
+      substituteInPlace sysdeps/generic/dl-cache.h \
+        --replace '# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"' '# define LD_SO_CACHE "/etc/${lib.head (lib.splitString "-" (lib.elemAt (lib.splitString "/" "$out") 3))}/ld.so.cache"'
     ''
     # FIXME: find a solution for infinite recursion in cross builds.
     # For now it's hopefully acceptable that IDN from libc doesn't reliably work.
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
index 0f852f6e632..40018de2769 100644
--- a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
+++ b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
@@ -36,16 +36,3 @@ index d29bdd69..c7124a65 100644

    unsigned int index = 0;
    static const char *system_dirs = SYSTEM_DIRS "\0";
-diff --git a/sysdeps/generic/dl-cache.h b/sysdeps/generic/dl-cache.h
-index df385dca..b907c214 100644
---- a/sysdeps/generic/dl-cache.h
-+++ b/sysdeps/generic/dl-cache.h
-@@ -35,7 +35,7 @@
- #endif
-
- #ifndef LD_SO_CACHE
--# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"
-+# define LD_SO_CACHE "/etc/ld-nix.so.cache"
- #endif
-
- #ifndef add_system_dir
```
Error:
```
error: list index 3 is out of bounds

       at /home/user/works/nixpkgs/pkgs/development/libraries/glibc/common.nix:120:129:

          119|       substituteInPlace sysdeps/generic/dl-cache.h \
          120|         --replace '# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"' '# define LD_SO_CACHE "/etc/${lib.head (lib.splitString "-" (lib.elemAt (lib.splitString "/" "$out") 3))}/ld.so.cache"'
             |                                                                                                                                 ^
          121|     ''
(use '--show-trace' to show detailed location information)

```

Is there another way or how to fix this variant?
