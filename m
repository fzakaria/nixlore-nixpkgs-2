From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] autoPatchelfHook: fix wrong ordering of debug info
Date: Wed, 08 Dec 2021 22:09:47 +0000
Message-ID: <149731.patch.46e857e8f922@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/46e857e8f9227effdbfc9f6b7e27b344bdb44440
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 6aaac53db90c..deb726a6f4d6 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -183,8 +183,7 @@ def autoPatchelfFile(path, runtime_deps):
 
             file_is_dynamic_executable = is_dynamic_executable(elf)
 
-            print("searching for dependencies of", path)
-            dependencies = map(Path, get_dependencies(elf))
+            file_dependencies = map(Path, get_dependencies(elf))
 
     except ELFError:
         return
@@ -197,10 +196,11 @@ def autoPatchelfFile(path, runtime_deps):
                 check=True)
         rpath += runtime_deps
 
+    print("searching for dependencies of", path)
     # Be sure to get the output of all missing dependencies instead of
     # failing at the first one, because it's more useful when working
     # on a new package where you don't yet know the dependencies.
-    for dep in dependencies:
+    for dep in file_dependencies:
         if dep.is_absolute() and dep.is_file():
             # This is an absolute path. If it exists, just use it.
             # Otherwise, we probably want this to produce an error when
