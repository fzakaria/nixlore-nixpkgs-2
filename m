From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] autoPatchelfHook: remove imprecise and incorrect warning
Date: Wed, 08 Dec 2021 22:09:52 +0000
Message-ID: <149731.patch.16d661d6090e@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/16d661d6090e41d53e8e15994d4a47c4b3364b59
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 3460e7e91fd9..301ada811d65 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -261,7 +261,7 @@ def autoPatchelf(
             dependencies += autoPatchelfFile(path, runtime_deps)
 
     missing = [dep for dep in dependencies if not dep.found]
-    
+
     # Print a summary of the missing dependencies at the end
     for dep in missing:
         print(f"auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
@@ -270,11 +270,6 @@ def autoPatchelf(
         sys.exit('auto-patchelf failed to find all the required dependencies.\n'
                  'Add the missing dependencies to --libs or use --ignore-missing.')
 
-    some_found = any(dep.found for dep in dependencies)
-    if not some_found:
-        print('auto-patchelf failed to find any file to patch.\n'
-              'It may have been misconfigured, or you may not need it.')
-
 
 def main():
     parser = argparse.ArgumentParser(
