From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: unconditionally apply the patch to fix PIE linkage on musl
Date: Wed, 11 Jan 2023 22:13:06 +0000
Message-ID: <210258.c1379553004@nixpkgs.nixlore.dev>
In-Reply-To: <210258@nixpkgs.nixlore.dev>
References: <210258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210258#issuecomment-1379553004
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies, underlying error happened due to downstream error of passing
`-no-pie` to `gcc` and passing `-pie` to `ld`. Hence the failure to handle
non-relocatable objects from crtbegin.o into a PIE binary (it should not
have been PIE in the first place)!

ld should always succeed linking `-no-pie` executables out of `-fPIE` (or `-fPIC`)
.o files. Thus it's a downstream failure. It if does not it's a toolchain bug.

I think this patch is still a correct thing to do, but it's not fundamental
to fix the failure. Just a minor optimization.

I'll expand your fix to apply unconditionally until we fix `cc/ld` wrapper handling of
`-no-pie` in `nixpkgs`.
