From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Mon, 09 Jan 2023 17:59:33 +0000
Message-ID: <209753.c1376030025@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1376030025
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, result with this variant `# define LD_SO_CACHE "/etc${placeholder "out"}/ld.so.cache"`:
```
#ifndef LD_SO_CACHE
# define LD_SO_CACHE "/etc/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/ld.so.cache"
#endif
```
I thought there would be an variant:
```
#ifndef LD_SO_CACHE
# define LD_SO_CACHE "/etc//nix/...-glibc-2.35-224/ld.so.cache"
#endif
```

This variant not working - `# define LD_SO_CACHE "/etc/${lib.head (lib.splitString "-" (lib.elemAt (lib.splitString "/" ${placeholder "out"}) 3))}/ld.so.cache"`:
```
error: syntax error, unexpected DOLLAR_CURLY, expecting ')'

       at /home/user/works/nixpkgs/pkgs/development/libraries/glibc/common.nix:120:161:

          119|       substituteInPlace sysdeps/generic/dl-cache.h \
          120|         --replace '# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"' '# define LD_SO_CACHE "/etc/${lib.head (lib.splitString "-" (lib.elemAt (lib.splitString "/" ${placeholder "out"}) 3))}/ld.so.cache"'
             |                                                                                                                                                                 ^
          121|     ''
(use '--show-trace' to show detailed location information)

```
