From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdcxx5, gcc throws a segmentation fault on compilation.
Date: Sun, 24 Apr 2022 17:41:20 +0000
Message-ID: <170055.c1107885961@nixpkgs.nixlore.dev>
In-Reply-To: <170055@nixpkgs.nixlore.dev>
References: <170055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170055#issuecomment-1107885961
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream `gcc-11.3.0` works (released recently), `gcc-11.2.0` crashes. Bisect gave https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=408d88af60e3268f7fad59fa393ec7e28922c435 which is https://gcc.gnu.org/PR101638.

I think it's reasonable to force `gcc-10`'s stdenv for `libstdcxx5` until we get fixed `gcc-11` into `nixpkgs`.
