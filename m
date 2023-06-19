From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.21.1 -> 0.22
Date: Mon, 19 Jun 2023 12:10:22 +0000
Message-ID: <238522.c1597074033@nixpkgs.nixlore.dev>
In-Reply-To: <238522@nixpkgs.nixlore.dev>
References: <238522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238522#issuecomment-1597074033
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building help2man is where the Darwin stdenv fails to build. This affects both the current and my reworked stdenv branch (which has some patches to use libiconvReal instead of Apple’s vendored libiconv).

```
checking for perl... perl
checking for module Locale::gettext... yes
checking for msgfmt... /nix/store/xj4m25kdadng4rawl04nsm8pzar9sx3y-gettext-0.22/bin/msgfmt
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking for library containing dlsym... none required
checking for library containing bindtextdomain... no
configure: error: bindtextdomain() required
```
