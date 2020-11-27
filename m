From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: fix cross
Date: Fri, 27 Nov 2020 02:19:16 +0000
Message-ID: <105102.r539672346@nixpkgs.nixlore.dev>
In-Reply-To: <105102@nixpkgs.nixlore.dev>
References: <105102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105102#pullrequestreview-539672346
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Before:
```
$ nix build -f . pkgsCross.aarch64-multiplatform.fribidi
builder for '/nix/store/asld67311lr380gpp02n9f35g04b9iin-fribidi-1.0.10-aarch64-unknown-linux-gnu.drv' failed with exit code 1; last 10 log lines:
  Has header "sys/times.h" : YES 
  Has header "strings.h" : YES (cached)
  Configuring config.h using configuration
  Has header "stdlib.h" : YES (cached)
  Has header "string.h" : YES (cached)
  Has header "strings.h" : YES (cached)
  
  gen.tab/meson.build:32:0: ERROR: No build machine compiler for "gen.tab/gen-unicode-version.c"
  
  A full log can be found at /build/fribidi-1.0.10/build/meson-logs/meson-log.txt
[0 built (1 failed), 1 copied (1.1 MiB), 1.1 MiB DL]
error: build of '/nix/store/asld67311lr380gpp02n9f35g04b9iin-fribidi-1.0.10-aarch64-unknown-linux-gnu.drv' failed
```

After:
```
$ nix build -f . pkgsCross.aarch64-multiplatform.fribidi
[1 built, 0.0 MiB DL]
```

Nice!

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
