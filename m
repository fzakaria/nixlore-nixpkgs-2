From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2x import slowdown in latest derivation of Python for macOS with nixpkgs-unstable
Date: Sat, 10 Apr 2021 13:33:57 +0000
Message-ID: <118810.c817137650@nixpkgs.nixlore.dev>
In-Reply-To: <118810@nixpkgs.nixlore.dev>
References: <118810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118810#issuecomment-817137650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's most likely since 9d03ff52229f36ff4b4e9d0ee2db4a46b90512bb. Unoptimized bytecode is no longer included because it cannot be generated reproducibly (upstream issue https://bugs.python.org/issue34722). Optimized bytecode is available so running with `-O` or `-OO` should not give this issue and actually run faster, although some code may rely on code that is removed.

I am of the opinion that reproducibility is more important than performance, but of course the gap here will be huge. Related discussion for gcc https://github.com/NixOS/nixpkgs/pull/112928. This limitation for sure needs to be documented.
