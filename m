From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] autoPatchelfHook: Fix invalid borrow issue
Date: Wed, 08 Dec 2021 22:09:42 +0000
Message-ID: <149731.patch.aa4524fdaa61@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/aa4524fdaa61402bdcaa4f86276622257381403c
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index c4ca56471461..6aaac53db90c 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -37,15 +37,17 @@ def is_dynamic_executable(elf):
 
 
 def get_dependencies(elf):
+    dependencies = []
     # This convoluted code is here on purpose. For some reason, using
     # elf.get_section_by_name(".dynamic") does not always return an
     # instance of DynamicSection, but that is required to call iter_tags
     for section in elf.iter_sections():
         if isinstance(section, DynamicSection):
             for tag in section.iter_tags('DT_NEEDED'):
-                yield tag.needed
-            # There is only one dynamic section
-            break
+                dependencies.append(tag.needed)
+            break # There is only one dynamic section
+
+    return dependencies
 
 
 def get_rpath(elf):
@@ -60,8 +62,7 @@ def get_rpath(elf):
             for tag in section.iter_tags('DT_RPATH'):
                 return tag.rpath.split(':')
 
-            # There is only one dynamic section
-            break
+            break # There is only one dynamic section
 
     return []
 
