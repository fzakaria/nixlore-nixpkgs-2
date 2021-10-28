From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: fix selective decryption for non-root pools
Date: Thu, 28 Oct 2021 20:55:31 +0000
Message-ID: <140974.c954210791@nixpkgs.nixlore.dev>
In-Reply-To: <140974@nixpkgs.nixlore.dev>
References: <140974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140974#issuecomment-954210791
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justin-gerhardt, correct me if I'm wrong but `exit` does not act as `continue` AFAICS:

`continue` without subshell:
```
$ seq 3 | while read i; do echo x=$x; continue; echo i=$i; done
x=
x=
x=
```
Replacing `continue` by `exit`:
```
 $ seq 3 | while read i; do ( read x; echo x=$x; exit; ) </dev/null; echo i=$i; done
x=
i=1
x=
i=2
x=
i=3
```
Note that `echo i=$i` is executed, and that's not what is wanted AFAIU.

Keeping `continue` but using braces instead of parenthesis to avoid the subshell:
```
$ seq 3 | while read i; do { read x; echo x=$x; continue; } </dev/null; echo i=$i; done
x=
x=
x=
```
Note that `echo i=$i` is NOT executed, as wanted.
