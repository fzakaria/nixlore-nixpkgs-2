From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Thu, 22 Sep 2022 22:35:35 +0000
Message-ID: <191192.c1255626633@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1255626633
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would things Just Work for you if you passed `NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE` along with `-fsanitize` options?

> The -O2 seems unrelated to fortify ? Does it enable more check because the compiler propagate more informations ?

`glibc` headers rely on `__OPTIMIZE__` for fortify to work. Otherwise compiler does not see buffer sizes passed to fortified functions.
