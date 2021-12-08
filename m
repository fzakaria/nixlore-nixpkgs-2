From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] Apply suggestions from code review
Date: Wed, 08 Dec 2021 22:09:51 +0000
Message-ID: <149731.patch.568ccfede2cb@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/568ccfede2cbf4e4e50d4e063918e0720ab4e4bc
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 056bbb97ab9c..3460e7e91fd9 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -77,9 +77,11 @@ def get_osabi(elf):
     return elf.header["e_ident"]["EI_OSABI"]
 
 
-# Tests whether two OS ABIs are compatible, taking into account the
-# generally accepted compatibility of SVR4 ABI with other ABIs.
 def osabi_are_compatible(wanted, got):
+    """
+    Tests whether two OS ABIs are compatible, taking into account the
+    generally accepted compatibility of SVR4 ABI with other ABIs.
+    """
     if not wanted or not got:
         # One of the types couldn't be detected, so as a fallback we'll
         # assume they're compatible.
@@ -258,13 +260,13 @@ def autoPatchelf(
         if not path.is_symlink() and path.is_file():
             dependencies += autoPatchelfFile(path, runtime_deps)
 
+    missing = [dep for dep in dependencies if not dep.found]
+    
     # Print a summary of the missing dependencies at the end
-    for dep in dependencies:
-        if not dep.found:
-            print(f"auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
+    for dep in missing:
+        print(f"auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
 
-    any_missing = any(not dep.found for dep in dependencies)
-    if any_missing and not ignoreMissing:
+    if missing and not ignore_missing:
         sys.exit('auto-patchelf failed to find all the required dependencies.\n'
                  'Add the missing dependencies to --libs or use --ignore-missing.')
 
