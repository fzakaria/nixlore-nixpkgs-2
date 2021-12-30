From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` build fails on aarch64-darwin
Date: Thu, 30 Dec 2021 12:08:38 +0000
Message-ID: <152056.c1003001571@nixpkgs.nixlore.dev>
In-Reply-To: <152056@nixpkgs.nixlore.dev>
References: <152056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152056#issuecomment-1003001571
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISTM there is another issue present as aarch64-darwin as well, wrong detection of `lg-vaddr` - see https://github.com/jemalloc/jemalloc/issues/1997 - adding `"--with-lg-vaddr=48"` to `configureFlags` seems to help to build jemalloc with newer LLVM, but I am still getting test failures on aarch64-darwin.
