From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Wed, 16 Feb 2022 23:21:46 +0000
Message-ID: <160259.c1042404364@nixpkgs.nixlore.dev>
In-Reply-To: <160259@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#issuecomment-1042404364
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failure can be reproduced with `valgrind true`. In particular, Valgrind looks for `/usr/lib/debug/.build-id/b2/349b9bd14cc4da986c66895d5a6f238e4de2f9.debug`, which doesn’t exist, and doesn’t look at `/nix/store/zfspvsci7i0a953r7i5b44yfdnwbm0cw-glibc-2.33-108-debug/lib/debug/.build-id/b2/349b9bd14cc4da986c66895d5a6f238e4de2f9.debug` even with `--extra-debuginfo-path=/nix/store/zfspvsci7i0a953r7i5b44yfdnwbm0cw-glibc-2.33-108-debug/lib/debug`. Here’s a matching [upstream bug](https://bugs.kde.org/show_bug.cgi?id=386602).
