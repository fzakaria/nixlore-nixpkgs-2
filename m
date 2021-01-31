From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mktemp -p x -t yX` broken
Date: Sun, 31 Jan 2021 02:44:29 +0000
Message-ID: <111091.c770315658@nixpkgs.nixlore.dev>
In-Reply-To: <111091@nixpkgs.nixlore.dev>
References: <111091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111091#issuecomment-770315658
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree that this behavior is **absurd**, AFAIK it does work as-documented:
```console
  -t                  interpret TEMPLATE as a single file name component,
                        relative to a directory: $TMPDIR, if set; else the
                        directory specified via -p; else /tmp [deprecated]
```

The behavior you're reporting is the same as you'd see with homebrew-installed coreutils:
```console
$ gmktemp --dry-run -p /tmp -t delXXX
/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/delmGh
```
If you remove the `-t`, you'll see that `-p` works as you're expecting in both nix- and homebrew-installed coreutils:
```console
$ mktemp --dry-run -p /tmp
/tmp/tmp.uOvabLhQwT
$ gmktemp --dry-run -p /tmp
/tmp/tmp.glLzz4GKBr
```
Likewise, it also works as you expect if you unset TMPDIR before running your command:
```console
$ ( unset TMPDIR; mktemp --dry-run -p /tmp -t delXXX; )
/tmp/delFv6
$ ( unset TMPDIR; gmktemp --dry-run -p /tmp -t delXXX; )
/tmp/delFts
```

**Edit**: If you're seeing different behavior on another system, it's presumably because of a difference in how/whether/when/where TMPDIR is set.
