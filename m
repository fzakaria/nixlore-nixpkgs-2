From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Tue, 04 Apr 2023 19:49:24 +0000
Message-ID: <223282.c1496508946@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1496508946
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to introduce `lld` as default linker for the `llvmPackages_16.stdenv` as part of this?

@aaronmondal I'm definitely sympathetic to complaints about the `llvmPackages` stdenvs (at the least, it should be easier to get a stdenv with clang/llvm bintools) but unfortunately I don't think this PR is the right place to make this kind of change (for scope reasons and also because we'd want to mirror any change we make to the other `llvmPackages_*` sets which likely means targeting staging, etc, etc).

Like @RaitoBezarius I'm not confident I know all the factors at play. The only thing that strikes me as potentially problematic is that, as I understand it, `lld` support for some platforms is still somewhat incomplete (i.e. `lld` on macOS has improved a lot but it's still missing support for some less common `ld64` flags IIRC). This may not actually matter though – I'm not sure how pervasively `llvmPackages.stdenv` is used in nixpkgs and at least some of the users of it (chrome, firefox) swap out bintools to use `lld` anyways. (as mentioned in #142901 this also _used to be_ the default)

I saw your comment on #142901 – that definitely is the right place for this discussion. I'll try to post some thoughts there later this week; at minimum I think it makes sense to _offer_ a stdenv that has "platform" libcxx/compiler builtins/libc but LLVM `cc`/`bintools` even if we end up deciding not to make that `llvmPackages.stdenv`.
