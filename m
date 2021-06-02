From: "Farid Zakaria" <fmzakari@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdk8: fix sprintf patch
Date: Wed, 02 Jun 2021 03:16:11 +0000
Message-ID: <125326.patch.fa44962db910@nixpkgs.nixlore.dev>
In-Reply-To: <125326@nixpkgs.nixlore.dev>
References: <125326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125326/commits/fa44962db910f362c0df0da5b8103d87e2d8ce92
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a recent commit via #123708
The patch itself had an additional '%s' in the sprintf which is unsafe
depending on the surrounding memory.
---
 pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch b/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch
index 0664e745f57f..3780e95ea5b6 100644
--- a/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch
+++ b/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch
@@ -24,7 +24,7 @@ index c477851c1b..ff5e28d95b 100644
                                                       sizeof(SYS_EXT_DIR) + sizeof("/lib/") + strlen(cpu_arch) + sizeof(DEFAULT_LIBPATH) + 1,
                                                       mtInternal);
 -    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib/%s:" DEFAULT_LIBPATH, v, v_colon, cpu_arch);
-+    sprintf(ld_library_path, "%s%s", v);
++    sprintf(ld_library_path, "%s", v);
      Arguments::set_library_path(ld_library_path);
      FREE_C_HEAP_ARRAY(char, ld_library_path, mtInternal);
    }
