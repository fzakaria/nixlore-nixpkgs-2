From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: add sortHunks
Date: Mon, 17 Apr 2023 23:45:50 +0000
Message-ID: <226279.c1512243157@nixpkgs.nixlore.dev>
In-Reply-To: <226279@nixpkgs.nixlore.dev>
References: <226279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226279#issuecomment-1512243157
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, second, more serious, problem: `patchutils` can only distinguish hunks by filename, and as a result is incapable of dealing with patches containing multiple sections that modify the same file. See:

```ShellSession
$ curl https://gitlab.haskell.org/ghc/ghc/-/merge_requests/9897.patch | lsdiff
a/compiler/GHC/Settings.hs
a/compiler/GHC/Settings/IO.hs
a/compiler/GHC/SysTools/Tasks.hs
a/configure.ac
a/hadrian/bindist/Makefile
a/hadrian/cfg/system.config.in
a/hadrian/src/Rules/Generate.hs
b/m4/fp_ld_supports_response_files.m4
a/configure.ac
a/distrib/configure.ac.in
a/hadrian/bindist/config.mk.in
a/m4/fp_ld_supports_response_files.m4
a/m4/fp_ld_supports_response_files.m4
a/m4/fp_ld_supports_response_files.m4
a/m4/fp_ld_supports_response_files.m4
a/m4/fp_ld_supports_response_files.m4
```
