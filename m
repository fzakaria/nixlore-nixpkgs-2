From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] autoPatchelfHook: Fix symlink-reated issues
Date: Wed, 08 Dec 2021 22:09:38 +0000
Message-ID: <149731.patch.442b3352a46a@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/442b3352a46aefeebaad1b60945143d13811904b
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 5047ce202108..4bc10636074d 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -116,6 +116,7 @@ def populate_cache(initial, recursive=False):
             if not path.is_file():
                 continue
 
+            resolved = path.resolve()
             try:
                 with open_elf(path) as elf:
                     osabi = get_osabi(elf)
@@ -123,7 +124,7 @@ def populate_cache(initial, recursive=False):
                     rpath = [Path(p) for p in get_rpath(elf)
                                      if p and '$ORIGIN' not in p]
                     lib_dirs += rpath
-                    soname_cache[(path.name, arch)].append((path.parent, osabi))
+                    soname_cache[(path.name, arch)].append((resolved.parent, osabi))
 
             except ELFError:
                 # Not an ELF file in the right format
@@ -242,7 +243,7 @@ def autoPatchelf(
 
     missingDeps = {}
     for path in chain.from_iterable(glob(p, '*', recursive) for p in pathsToPatch):
-        if path.is_file():
+        if not path.is_symlink() and path.is_file():
             autoPatchelfFile(path, runtime_deps)
 
     # Print a summary of the missing dependencies at the end
