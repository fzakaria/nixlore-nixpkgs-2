From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 10 Apr 2023 13:08:26 +0000
Message-ID: <209870.c1501796282@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1501796282
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this change broke xz on native armv7l-linux:
> ```
> $ git bisect start
> $ git bisect good c29ccca1a3158d7ccd38b0a82ffa3a270ab4875a
> $ git bisect bad 20d94e414f823937b7886e50d98b75d40a20c316
> $ git bisect run nix-build . --no-out-link -A pkgs.xz -Q --system armv7l-linux
> ```

Seemingly minimal attribute to break it is `stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz`:

```
$ nix build --no-link -f. stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz --argstr system armv7l-linux
...
configure: error: Required header file(s) are missing.
```

```
$ nix develop -f. stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz --argstr system armv7l-linux
$$>genericBuild
...
$$ cat config.log
...
In file included from /nix/store/mc608qn30hx397chlv29kljfhm8mcaja-glibc-2.37-8-dev/include/sys/stat.h:465,
                 from conftest.c:104:
/nix/store/qc5znxbfcm7gy30s3p6j9pfhaxla5w2j-xgcc-12.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/12.2.0/include-fixed/bits/statx.h:38:25: error: missing binary operator before token "("
   38 | #if __glibc_has_include ("__linux__/stat.h")
      |                         ^
```

I think we suffer from the use of glibc's headers that come from bootstrapTools. Upstream glibc was already fixed a few years ago: https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=bfa864e1645e140da2e1aae3cf0d0ba0674f6eb5
