From: "nickdesaulniers" <nickdesaulniers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Sun, 21 Jan 2024 23:48:33 +0000
Message-ID: <242244.c1902808576@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1902808576
X-GitHub-Login: nickdesaulniers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does nixos wrap the invocation of the kernel's build system (i.e. the invocation of `make`)? If so, then maybe it's appropriate for that build config to set a `make` command line var like KLDFLAGS.  Oh, kbuild doesn't have KLDFLAGS like it does KCFLAGS according to https://docs.kernel.org/kbuild/kbuild.html. ARGH

Based on @maskray's input, then a kernel patch adding `--no-dynamic-linker` when `$(LD) == lld` is appropriate.
