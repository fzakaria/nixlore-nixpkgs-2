From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Sat, 08 Jan 2022 12:56:00 +0000
Message-ID: <146451.c1007985123@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1007985123
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also checked build on another PC. The package build took 4 hours.
Build fails with this error:
```
sss..ss....s...s..........................s.....s.s..s............s..ss.s..s....sss.........ss.........s....s............s......s.s....s...s..s.s............s..s.......ss...............s....
--- /build/mercurial-6.0.1/tests/test-shelve2.t
+++ /build/mercurial-6.0.1/tests/test-shelve2.t#phasebased#abortflag#continueflag.err
@@ -904,33 +904,28 @@
   $ rm .hg/shelved/default.shelve
   $ hg unshelve
   unshelving change 'default'
-  temporarily committing pending changes (restore with 'hg unshelve --abort')
-  rebasing shelved changes
-  merging a
-  warning: conflicts while merging a! (edit, then use 'hg resolve --mark')
-  unresolved conflicts (see 'hg resolve', then 'hg unshelve --continue')
-  [240]
   $ hg abort
-  unshelve of 'default' aborted
+  abort: no unshelve in progress
+  [20]

 Unshelve without .shelve metadata (can happen when upgrading a repository with old shelve)

   $ cat .hg/shelved/default.shelve
-  node=82e0cb9893247d12667017593ce1e5655860f1ac
+  cat: .hg/shelved/default.shelve: $ENOENT$
+  [1]
   $ hg strip --hidden --rev 82e0cb989324 --no-backup
   $ rm .hg/shelved/default.shelve
-  $ hg unshelve
-  unshelving change 'default'
-  temporarily committing pending changes (restore with 'hg unshelve --abort')
-  rebasing shelved changes
-  merging a
-  warning: conflicts while merging a! (edit, then use 'hg resolve --mark')
-  unresolved conflicts (see 'hg resolve', then 'hg unshelve --continue')
-  [240]
+  rm: cannot remove '.hg/shelved/default.shelve': $ENOENT$
+  [1]
+  $ hg unshelve
+  abort: no shelved changes to apply!
+  [20]
   $ cat .hg/shelved/default.shelve
-  node=82e0cb9893247d12667017593ce1e5655860f1ac
+  cat: .hg/shelved/default.shelve: $ENOENT$
+  [1]
   $ hg abort
-  unshelve of 'default' aborted
+  abort: no unshelve in progress
+  [20]

 #endif


ERROR: test-shelve2.t#phasebased#abortflag#continueflag output changed
!....................s....................................s...............s.....................s...................................................s.....s...s.....s......s......s................$
```
