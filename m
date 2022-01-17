From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/update.nix: use ascii arrow
Date: Mon, 17 Jan 2022 09:29:07 +0000
Message-ID: <155309.patch.8d085589757e@nixpkgs.nixlore.dev>
In-Reply-To: <155309@nixpkgs.nixlore.dev>
References: <155309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155309/commits/8d085589757ecc8161f2d390d63d01240cb4dd3e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index 07e0b5c68305..92cb35cbb830 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -87,7 +87,7 @@ async def commit_changes(name: str, merge_lock: asyncio.Lock, worktree: str, bra
         # Git can only handle a single index operation at a time
         async with merge_lock:
             await check_subprocess('git', 'add', *change['files'], cwd=worktree)
-            commit_message = '{attrPath}: {oldVersion} → {newVersion}'.format(**change)
+            commit_message = '{attrPath}: {oldVersion} -> {newVersion}'.format(**change)
             if 'commitMessage' in change:
                 commit_message = change['commitMessage']
             elif 'commitBody' in change:
