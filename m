From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers/scripts/update.nix: Do not try to access stderr for merges
Date: Thu, 20 Apr 2023 07:15:24 +0000
Message-ID: <227209.patch.9805f72b534e@nixpkgs.nixlore.dev>
In-Reply-To: <227209@nixpkgs.nixlore.dev>
References: <227209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227209/commits/9805f72b534e3e202b61411382b7973b2c4cfa87
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not capture it there.
---
 maintainers/scripts/update.py | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index f7580d69a316..ff08d188effa 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -83,7 +83,15 @@ async def run_update_script(nixpkgs_root: str, merge_lock: asyncio.Lock, temp_di
             cwd=worktree,
         )
 
-        await merge_changes(merge_lock, package, update_info, temp_dir)
+        try:
+            await merge_changes(merge_lock, package, update_info, temp_dir)
+        except CalledProcessError as e:
+            if keep_going:
+                eprint(f" - {package['name']}: ERROR")
+                eprint()
+                eprint(f"--- FAILED TO MERGE CHANGES FOR {package['name']} ----------------")
+            else:
+                raise UpdateFailedException(f"Merging changes for package {package['name']} failed with exit code {e.process.returncode}")
     except KeyboardInterrupt as e:
         eprint('Cancelling…')
         raise asyncio.exceptions.CancelledError()
