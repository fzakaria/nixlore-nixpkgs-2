From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 06 Feb 2024 09:27:57 +0000
Message-ID: <248547.c1929106005@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1929106005
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I currently do something similar in my dev shell so that LD_LIBRARY_PATH isn't shell wide.

This would not work if your Python scripts then calls binaries outside of the Nix env though. One could make the case that then you forgot to declare all dependencies for your Nix env. But I think there might be some legitimate use cases which we wouldn't support then, e.g. anything that wraps commands passed in by the user.

One thing I'm currently still trying (on and off, due to lack of time) is wrapping the Python interpreter in something like:
```bash
${stdenv.cc.libc}/lib/ld-linux.so.2 --library-path "${nix-env}/lib" "${python}/bin/python" "$@"
```

See the [`ld.so(8) man page`](https://man7.org/linux/man-pages/man8/ld.so.8.html).

That doesn't set an environment variable at all, and so also doesn't propagate to subprocesses.

The annoying thing is you now have to wrap all binaries in your nix env though. And you can only wrap native binaries this way, not shell scripts.

It does seem to kind-of work though. 

With this PR we could use `--fallback-path` instead. Maybe that is the answer to my concerns in my comment above (https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1928959521) :thinking:.
