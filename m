From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Tue, 24 Feb 2026 13:39:59 +0000
Message-ID: <123095.c3951950564@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-3951950564
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's looking like upstream Mes 0.29 will include the necessary patches to bootstrap aarch64-linux natively:
https://lists.gnu.org/archive/html/bug-mes/2026-02/msg00005.html

I'm looking at the possibility of cross-bootstrapping exotic platforms from x86_64-linux, such that minimal-bootstrap first builds a small x86_64-linux-musl userland, then cross-compiles bootstrap tools for the real `localSystem` (e.g. `s390x-unknown-linux-gnu`) and only then goes into stdenv.

That kind of setup would also help make the current bootstrap more robust; right now even the native bootstrap gcc is a weird hybrid/Frankenstein that believes it is compiling for glibc even before glibc is available. This caused the breakage that is blocking #487398 on i686-linux. So I'm hoping that with an early cross-compiling setup, minimal-bootstrap could be "honest" to gcc about the build/host/target tuples, such that the bootstrap would eventually go:
`gcc (build=host=target=x86_64-linux-musl)` -> `gcc (build=host=x86_64-linux-musl, target=x86_64-linux-gnu)` -> `gcc (build=x86_64-linux-musl, host=target=x86_64-linux-gnu)`
