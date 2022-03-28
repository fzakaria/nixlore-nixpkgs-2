From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adapt semantics of autopatchelfHook for single files
Date: Mon, 28 Mar 2022 17:46:03 +0000
Message-ID: <166118.patch.3e11359f8003@nixpkgs.nixlore.dev>
In-Reply-To: <166118@nixpkgs.nixlore.dev>
References: <166118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166118/commits/3e11359f80037cdb2df15294dd62961f6cd4b118
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/breitbandmessung/default.nix | 2 +-
 pkgs/build-support/setup-hooks/auto-patchelf.py           | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/breitbandmessung/default.nix b/pkgs/applications/networking/breitbandmessung/default.nix
index 31f33be38670..de076c5e094d 100644
--- a/pkgs/applications/networking/breitbandmessung/default.nix
+++ b/pkgs/applications/networking/breitbandmessung/default.nix
@@ -101,7 +101,7 @@ let
         chmod -R g-w $out
 
         addAutoPatchelfSearchPath --no-recurse $out/opt/Breitbandmessung
-        autoPatchelfFile $out/opt/Breitbandmessung/breitbandmessung
+        autoPatchelf $out/opt/Breitbandmessung/breitbandmessung
 
         makeWrapper $out/opt/Breitbandmessung/breitbandmessung $out/bin/breitbandmessung \
           --prefix PATH : ${binPath}
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 26fd623e3da0..fa92f48f6bc3 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -110,7 +110,8 @@ def osabi_are_compatible(wanted: str, got: str) -> bool:
 
 
 def glob(path: Path, pattern: str, recursive: bool) -> Iterator[Path]:
-    return path.rglob(pattern) if recursive else path.glob(pattern)
+    yield path
+    yield from path.rglob(pattern) if recursive else path.glob(pattern)
 
 
 cached_paths: Set[Path] = set()
