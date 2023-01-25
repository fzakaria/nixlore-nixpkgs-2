From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 2.4 -> 3.0
Date: Wed, 25 Jan 2023 22:11:46 +0000
Message-ID: <212675.c1404293951@nixpkgs.nixlore.dev>
In-Reply-To: <212675@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675#issuecomment-1404293951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails build when `autoconf` triggers, possibly incomplete `gnulib` bindling:

```
configure:8964: error: possibly undefined macro: gl_ANYTHREADLIB_EARLY
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure:23758: error: possibly undefined macro: gl_PTHREADLIB
configure:23843: error: possibly undefined macro: gl_WEAK_SYMBOLS
autoreconf: error: /nix/store/pacd8pk0k2gfmsvs2qlysrgil09hgjns-autoconf-2.71/bin/autoconf failed with exit status: 1
```

Filed https://sourceware.org/PR30051 upstream.
`autoreconf -if` is unsupported upstream. Dropped `autoreconfHook`.
