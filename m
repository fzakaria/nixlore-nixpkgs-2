From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: add sortHunks
Date: Tue, 18 Apr 2023 00:10:53 +0000
Message-ID: <226279.c1512263407@nixpkgs.nixlore.dev>
In-Reply-To: <226279@nixpkgs.nixlore.dev>
References: <226279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226279#issuecomment-1512263407
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it could be fixed by using the `--number-files` option.

```ShellSession
$ curl https://gitlab.haskell.org/ghc/ghc/-/merge_requests/9897.patch | lsdiff --number-files
File #1         a/compiler/GHC/Settings.hs
File #2         a/compiler/GHC/Settings/IO.hs
File #3         a/compiler/GHC/SysTools/Tasks.hs
File #4         a/configure.ac
File #5         a/hadrian/bindist/Makefile
File #6         a/hadrian/cfg/system.config.in
File #7         a/hadrian/src/Rules/Generate.hs
File #8         b/m4/fp_ld_supports_response_files.m4
File #9         a/configure.ac
File #10        a/distrib/configure.ac.in
File #11        a/hadrian/bindist/config.mk.in
File #12        a/m4/fp_ld_supports_response_files.m4
File #13        a/m4/fp_ld_supports_response_files.m4
File #14        a/m4/fp_ld_supports_response_files.m4
File #15        a/m4/fp_ld_supports_response_files.m4
File #16        a/m4/fp_ld_supports_response_files.m4
```

But also I've learned that `.diff` URLs work for this without needing the `sortHunks` option.
