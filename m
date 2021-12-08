From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] fixup! autoPatchelfHook: Untangle the executable detection logic
Date: Wed, 08 Dec 2021 22:09:41 +0000
Message-ID: <149731.patch.811e1a0901d1@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/811e1a0901d163a4326f0bd8dcad95f1b437dc4a
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 93fcdd898098..c4ca56471461 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -175,7 +175,7 @@ def autoPatchelfFile(path, runtime_deps):
                 return
 
             file_osabi = get_osabi(elf)
-            if osabi_are_compatible(interpreter_osabi, file_osabi):
+            if not osabi_are_compatible(interpreter_osabi, file_osabi):
                 print(f"skipping {path} because its OS ABI ({file_osabi}) is"
                       f" not compatible with target ({interpreter_osabi})")
                 return
