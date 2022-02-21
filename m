From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/scripts/update.nix: Add experimental support for customizing commit message
Date: Mon, 21 Feb 2022 18:13:41 +0000
Message-ID: <161260.patch.3cce255fc159@nixpkgs.nixlore.dev>
In-Reply-To: <161260@nixpkgs.nixlore.dev>
References: <161260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161260/commits/3cce255fc1598ce9c7d0c871dbd6dbcd4271e211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index 06b12a0ee04e..07e0b5c68305 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -88,6 +88,10 @@ async def commit_changes(name: str, merge_lock: asyncio.Lock, worktree: str, bra
         async with merge_lock:
             await check_subprocess('git', 'add', *change['files'], cwd=worktree)
             commit_message = '{attrPath}: {oldVersion} → {newVersion}'.format(**change)
+            if 'commitMessage' in change:
+                commit_message = change['commitMessage']
+            elif 'commitBody' in change:
+                commit_message = commit_message + '\n\n' + change['commitBody']
             await check_subprocess('git', 'commit', '--quiet', '-m', commit_message, cwd=worktree)
             await check_subprocess('git', 'cherry-pick', branch)
 
