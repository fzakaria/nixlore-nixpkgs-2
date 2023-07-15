From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnunet: 0.17.6 -> 0.19.4
Date: Sat, 15 Jul 2023 23:03:22 +0000
Message-ID: <243572.c1636909211@nixpkgs.nixlore.dev>
In-Reply-To: <243572@nixpkgs.nixlore.dev>
References: <243572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243572#issuecomment-1636909211
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243572` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnunet-gtk
- taler-exchange
- taler-merchant

  1 package built:

- gnunet

This breaks its dependents, those might require updates as well:
```
error: builder for '/nix/store/flnj2mddj7vpij69ja3lka11v4rdnwkd-gnunet-gtk-0.15.0.drv' failed with exit code 1;
       last 10 log lines:
       > checking for GLADE... yes
       > checking for gnutls... --with-gnutls not specified
       > checking gnutls/abstract.h usability... yes
       > checking gnutls/abstract.h presence... yes
       > checking for gnutls/abstract.h... yes
       > checking for gnutls_pubkey_import in -lgnutls... yes
       > checking for GNUnet core... /nix/store/ssq4z2zhlqp42ksx0n4gcbbmb74vk4v2-gnunet-0.19.4
       > checking for GNUnet util library in /nix/store/ssq4z2zhlqp42ksx0n4gcbbmb74vk4v2-gnunet-0.19.4... checking for gnunet/gnunet_util_lib.h... no
       > checking for gnunet/gnunet_conversation_service.h... no
       > configure: error: gnunet-gtk requires GNUnet
       For full logs, run 'nix log /nix/store/flnj2mddj7vpij69ja3lka11v4rdnwkd-gnunet-gtk-0.15.0.drv'.
error: builder for '/nix/store/i100a9i43cqr4flrrla0ad18vy46nh4f-taler-exchange-unstable-2022-07-17.drv' failed with exit code 2;
       last 10 log lines:
       >    49 | #include <gnunet/platform.h>
       >       |          ^~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[3]: *** [Makefile:1147: age_restriction.lo] Error 1
       > make[3]: Leaving directory '/build/exchange-93b45e6/src/util'
       > make[2]: *** [Makefile:524: all-recursive] Error 1
       > make[2]: Leaving directory '/build/exchange-93b45e6/src'
       > make[1]: *** [Makefile:508: all-recursive] Error 1
       > make[1]: Leaving directory '/build/exchange-93b45e6'
       > make: *** [Makefile:440: all] Error 2
       For full logs, run 'nix log /nix/store/i100a9i43cqr4flrrla0ad18vy46nh4f-taler-exchange-unstable-2022-07-17.drv'.
```
Note this is a duplicate of #198607 (which hasn't seen activity in a while but has the same build issues).
