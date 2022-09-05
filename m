From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Mon, 05 Sep 2022 21:08:05 +0000
Message-ID: <177952.c1237457377@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1237457377
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaces in `PATH` (or any paths) are hard. It would be nice to support it in more places if easily feasible. I don't think quoting achieves the intended goal (but I did not test heavily, i provide a silly broken example scenario below).

In practice I see a few obstacles:
- When I grep `nixpkgs` for `$out` it looks like only 5K instances quote it while 25K don't. Including `nixpkgs` manual itself.
- Many conventions assume commands with arguments being passed as space separated entities, like NM="/path/to/nm -B"
- `glibc`'s `LD_PRELOAD` (as an example) considers whitespace a separator (along with `:`). I would not expect paths with whitespace (escaped or not) to work consistently.

I think that adding escapes will fix some use sites and will break other use sites. It depends so much on the usage context:

```
$ mkdir 'a b'
$ cmd="ls -ld /"
$ $cmd
drwxr-xr-x 1 root root 108 Aug 15 14:27 /

$ cmd="ls -ld $(printf '%q' 'a b')"
$ $cmd
ls: cannot access 'a\': No such file or directory
ls: cannot access 'b': No such file or directory
```

Is it an unreasonable usage? Maybe. Bash arrays would be less prone to such issues. And it's also very common one, including outside world like `./configure` code.

But my worry should not stop you from fixing "obviously correct"(c) cases. I suggest raising PRs for specific cases and see if you can make it to work.
