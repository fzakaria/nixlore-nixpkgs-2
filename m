From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Wed, 29 Jul 2020 14:12:47 +0000
Message-ID: <93716.c665689045@nixpkgs.nixlore.dev>
In-Reply-To: <93716@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-665689045
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting this merged! 

I just tried building the native-comp emacs on darwin (which I know works outside nix; most instructions refer to homebrew), and found two errors: One is fixed by 3a79681eb45df9c89d1de613114394f49582f0d6 (which fixes installation of libgccjit), and the other is that https://github.com/NixOS/nixpkgs/pull/93716/files#diff-c88608e19b22610f68cf3cce033c0678R69 depends on `stdenv.glibc`, which doesn't work on Darwin. I'm building a merged set of those two fixes (replacing glibc with libc), and hope to submit a follow-on PR soon: building the world just takes a few hours on this 4-core macbook pro.
