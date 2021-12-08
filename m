From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] autoPatchelfHook: Revert dubious patchelf invocation test
Date: Wed, 08 Dec 2021 22:09:39 +0000
Message-ID: <149731.patch.ba54671cad4a@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/ba54671cad4a0411c3e32cd5f0d23206cf4933a5
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/auto-patchelf.py | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 4bc10636074d..16d076f0b2fa 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -162,28 +162,10 @@ def autoPatchelfFile(path, runtime_deps):
 
             print("searching for dependencies of", path)
             dependencies = list(map(Path, get_dependencies(elf)))
-            file_rpath = ':'.join(get_rpath(elf))
 
     except ELFError:
         return
 
-    # At this point we do not use elftools anymore. As there may be a slight
-    # mismatch in how elftools and patchelf interpret ELF files, We want to
-    # make sure that they agree on the values read, and that patchelf does not
-    # choke on reading the file. This ensures compatibility with the bash
-    # autoPatchelf script which relied only on patchelf and ignored files that
-    # it could no understand.
-    res = subprocess.run(
-            ["patchelf", "--print-rpath", path.as_posix()],
-            capture_output=True,
-            text=True)
-    if res.returncode != 0:
-        return
-    patchelf_rpath = res.stdout.strip()
-    if file_rpath != patchelf_rpath:
-        print(f"Rpath detection mismatch: elftools found {file_rpath}"
-              f" while patchelf found {patchelf_rpath}")
-
     rpath = []
     if file_is_executable:
         print("setting interpreter of", path)
