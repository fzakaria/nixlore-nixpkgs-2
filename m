From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Sun, 06 Dec 2020 22:08:03 +0000
Message-ID: <89315.c739572609@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-739572609
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can observe the same behavior as the OP. I am pretty desperate.

All the basic linux programs seem to be busybox commands.
```
# readlink $(which less)
/nix/store/hf8bf3n475a5ag6hj5983zs5d16c77fd-busybox-1.31.1/bin/less
```

I am bringing this up since my man pages don't work anymore

```
# man man
man: no manual entry for 'man'
# ls /run/current-system/sw/share/man/man1/man.1.gz 
/run/current-system/sw/share/man/man1/man.1.gz
```

And other nixos commands are doing weird things, e.g.:
```
# nixos-container create my-system --flake grep: unrecognized option '--flake'
BusyBox v1.31.1 () multi-call binary.

Usage: grep [-HhnlLoqvsriwFE] [-m N] [-A/B/C N] PATTERN/-e PATTERN.../-f FILE [FILE]...

Search for PATTERN in FILEs (or stdin)

	-H	Add 'filename:' prefix
	-h	Do not add 'filename:' prefix
	-n	Add 'line_no:' prefix
	-l	Show only names of files that match
	-L	Show only names of files that don't match
	-c	Show only count of matching lines
	-o	Show only the matching part of line
	-q	Quiet. Return 0 if PATTERN is found, 1 otherwise
	-v	Select non-matching lines
	-s	Suppress open and read errors
	-r	Recurse
	-i	Ignore case
	-w	Match whole words only
	-x	Match whole lines only
	-F	PATTERN is a literal (not regexp)
	-E	PATTERN is an extended regexp
	-m N	Match up to N times per file
	-A N	Print N lines of trailing context
	-B N	Print N lines of leading context
	-C N	Same as '-A N -B N'
	-e PTRN	Pattern to match
	-f FILE	Read pattern from file
```
This output appears when I try to expand the command `nixos-container create my-system --flake ` and then tap TAB to complete.
