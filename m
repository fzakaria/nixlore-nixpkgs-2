From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `libc.so` file of `glibc` is not a shared object.
Date: Fri, 08 Sep 2023 18:49:06 +0000
Message-ID: <253889.c1712091194@nixpkgs.nixlore.dev>
In-Reply-To: <253889@nixpkgs.nixlore.dev>
References: <253889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253889#issuecomment-1712091194
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how upstream ships `glibc`. It's not specific to `nixpkgs`.

Applications should never link against `libc.so` directly (unless they are linker able to read linker scripts). `DT_NEEDED` (or `dlopen()` call) entry should contain `libc.so.6`.
