From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Tue, 02 May 2023 19:06:52 +0000
Message-ID: <224474.c1532004432@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1532004432
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has regressed `git show <TAB>`:
```console
$ git show bash: local: `/nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/ls': not a valid identifier
```
by breaking `__git_complete_revlist_file`:
```diff
 
 __git_complete_revlist_file ()
 {
-	local dequoted_word pfx ls ref cur_="$cur"
+	local dequoted_word pfx /nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/ls ref cur_="$cur"
 	case "$cur_" in
 	*..?*:*)
 		return
```
That `ls` is a variable name, not a command.
