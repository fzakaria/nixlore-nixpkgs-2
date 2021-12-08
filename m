From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] Update pkgs/build-support/setup-hooks/auto-patchelf.py
Date: Wed, 08 Dec 2021 22:09:31 +0000
Message-ID: <149731.patch.8ed40622a1aa@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/8ed40622a1aa1e9b06807b1e5b361586683fa323
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 513f02c9c082..ae54b0b35494 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -202,7 +202,7 @@ def autoPatchelfFile(elf, runtimeDeps):
     # new package where you don't yet know its dependencies.
 
     for dep in missing:
-        if dep.startswith("/"):
+        if dep.is_absolute():
             # This is an absolute path. If it exists, just use it. Otherwise,
             # we probably want this to produce an error when checked (because
             # just updating the rpath won't satisfy it).
