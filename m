From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soundtouch building with -Ofast causes numpy warnings
Date: Sat, 22 Feb 2025 22:23:24 +0000
Message-ID: <224097.c2676428237@nixpkgs.nixlore.dev>
In-Reply-To: <224097@nixpkgs.nixlore.dev>
References: <224097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224097#issuecomment-2676428237
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's an instance of https://trofi.github.io/posts/302-Ofast-and-ffast-math-non-local-effects.html. Tl;DR is: `-Ofast`  implies `-funsafe-math-optimizations` which adds `crtfastmath.o` to any library or executable and breaks precision if any program loading that library. Since `gcc-13` (default in `nixpkgs`) `gcc` stopped adding `crtfastmath.o` to libraryes built with `-Ofast` and that should mitigate it.
