From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert #224474, git completion command patching
Date: Wed, 03 May 2023 01:26:10 +0000
Message-ID: <229540.c1532347372@nixpkgs.nixlore.dev>
In-Reply-To: <229540@nixpkgs.nixlore.dev>
References: <229540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229540#issuecomment-1532347372
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other commit b5d052d438df99d5a80e7c126551656d5ba74f75 from #224474 should be reverted too, because this diff broke `git grep --<TAB>`:
```diff
 _git_grep ()
 {
 	__git_has_doubledash && return
 
 	case "$cur" in
 	--*)
-		__gitcomp_builtin grep
+		__gitcomp_builtin /nix/store/4sd4qx367yqczyrwfvr0p7cd0p5357sf-gnugrep-3.7/bin/grep
 		return
 		;;
 	esac
```
The `grep` argument here was referring to the `git grep` subcommand, not the GNU `grep` binary.
