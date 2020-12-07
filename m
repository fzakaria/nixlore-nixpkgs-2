From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! taskwarrior: 2.5.1 -> 2.5.2
Date: Mon, 07 Dec 2020 09:50:31 +0000
Message-ID: <106156.patch.7dbfa6555694@nixpkgs.nixlore.dev>
In-Reply-To: <106156@nixpkgs.nixlore.dev>
References: <106156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106156/commits/7dbfa6555694f588500847ca4e546f54e560dfea
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...etion-quote-pattern-argument-to-grep.patch | 28 -------------------
 1 file changed, 28 deletions(-)
 delete mode 100644 pkgs/applications/misc/taskwarrior/0001-bash-completion-quote-pattern-argument-to-grep.patch

diff --git a/pkgs/applications/misc/taskwarrior/0001-bash-completion-quote-pattern-argument-to-grep.patch b/pkgs/applications/misc/taskwarrior/0001-bash-completion-quote-pattern-argument-to-grep.patch
deleted file mode 100644
index 8e5c0139e555..000000000000
--- a/pkgs/applications/misc/taskwarrior/0001-bash-completion-quote-pattern-argument-to-grep.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 0d677475b710b9bb61d4b3ac5435c36b47d3a155 Mon Sep 17 00:00:00 2001
-From: Peter Simons <simons@cryp.to>
-Date: Wed, 8 Feb 2017 11:28:42 +0100
-Subject: [PATCH] bash-completion: quote pattern argument to grep
-
-Without the quotes, bash might expand that pattern based on the contents of the
-current working directory or -- if nullglob is set -- the argument disappears
-outright if no directory entry matches.
----
- scripts/bash/task.sh | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/scripts/bash/task.sh b/scripts/bash/task.sh
-index e0c7fb03..d15ed3eb 100644
---- a/scripts/bash/task.sh
-+++ b/scripts/bash/task.sh
-@@ -72,7 +72,7 @@ _task_offer_contexts() {
-     COMPREPLY=( $(compgen -W "$($taskcommand _context) define delete list none show" -- $cur) )
- }
- 
--_task_context_alias=$($taskcommand show | grep alias.*context | cut -d' ' -f1 | cut -d. -f2)
-+_task_context_alias=$($taskcommand show | grep "alias.*context" | cut -d' ' -f1 | cut -d. -f2)
- 
- _task()
- {
--- 
-2.11.1
-
