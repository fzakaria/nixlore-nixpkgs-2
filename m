From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 19 Jan 2023 08:28:22 +0000
Message-ID: <202526.c1396607139@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1396607139
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think doing it like Arch folks plan to is better. Instead of dropping x86-64-v1, make caches for both. Also, instead of -v2 it would be better to jump straight to -v3 which supports eg. AVX2. Benchmark results comparing v1, v2 and v3 are on [Arch mailing list](https://lists.archlinux.org/pipermail/arch-general/2021-March/048739.html)

Also "It looks like GCC's autovectorisation does not make much use from the
instructions added in SSE3/SSSE3/SSE4." - maybe it would be a good idea to experiment with rebuilding most of NixOS with latest LLVM/clang like eg. Android, OpenBSD and Darwin based systems do?
