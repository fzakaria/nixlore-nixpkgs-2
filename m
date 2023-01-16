From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Mon, 16 Jan 2023 19:40:34 +0000
Message-ID: <211126.c1384478134@nixpkgs.nixlore.dev>
In-Reply-To: <211126@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#issuecomment-1384478134
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from `binutils` possibly able to fail kernel build (there are some DRAWF generation changes that might need a new `pahole` release) I also did a bit of `nixpkgs`-specific changes: `-lbfd` library is not visible by default until you include `libbfd` attribute. I don't expect too many build failures, but there might be some.

I'm wondering if we should create a hydra jobset to see how much fallout we will have. Before doing that I'd still like to:
- [x] build my full `system`
- [x] build all reverse dependencies that mention:
  - [x] `libbfd`
  - [x] `libopcodes`
  - [x] `binutils-unwrapped`
  - [x] `binutils-unwrapped-all-targets`
- [x] build a few cross-compilers: TODO list of tried ones
- [x] fix the fallout:
  - [x] linux_latest fails due to `pahole` limitation (needs pahole update): `Unsupported DW_TAG_unspecified_type(0x3b)`
  - [x] `llvm_12`: fails to find `plugin-api.h` in `libbfd.dev`
