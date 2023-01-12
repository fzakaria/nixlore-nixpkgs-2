From: "papag00se" <papag00se@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect tests fail for non-sandboxed, non-NixOS builds due to system()
Date: Thu, 12 Jan 2023 00:34:41 +0000
Message-ID: <164754.c1379658780@nixpkgs.nixlore.dev>
In-Reply-To: <164754@nixpkgs.nixlore.dev>
References: <164754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164754#issuecomment-1379658780
X-GitHub-Login: papag00se
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has there been any progress on this? I am running into this today inside of a Docker container based on `ubuntu:latest`

```
sh: symbol lookup error: /nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
test: test.c:41: test_system: Assertion `system(TESTPATH) == 0' failed.
/nix/store/av415bdh58v1n9xsci1i4r1pd9bmzqsy-stdenv-linux/setup: line 1357: 1100760 Aborted                 (core dumped) NIX_REDIRECTS="/foo/bar/test=/nix/store/l3l6y4b4wj6v46adlpy092iq5fxaqc0m-coreutils-9.0/bin/true:/bar/baz=$(mktemp -d)" ./test
error: builder for '/nix/store/vxn47cjr1455bq351ibgwidz0gmw18wj-libredirect-0.drv' failed with exit code 134
error: 1 dependencies of derivation '/nix/store/yp910lzi1px6nikgz7kx0k4l27rmlqfh-openssh-8.8p1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cnnmjwk2ffkr8zr2fdm12mqv1kpi4343-git-2.35.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y43h4h7zsqgqagb184v52k1dzw867s1p-git-ls-files.drv' failed to build
```
Single user install by a non-root user in the sudoers group.
