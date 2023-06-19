From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Mon, 19 Jun 2023 18:38:50 +0000
Message-ID: <238597.c1597607092@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1597607092
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani  you about this snippet?
```
    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
      # The following warning is triggered with (at least) gcc >=
      # 12, but appears to occur only for cross compiles.
      NIX_CFLAGS_COMPILE = "-Wno-maybe-uninitialized";
    };
```
In my setup it not failed, but I can add this fragment, if you feel it important.
