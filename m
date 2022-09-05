From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Mon, 05 Sep 2022 13:37:05 +0000
Message-ID: <188381.c1237044021@nixpkgs.nixlore.dev>
In-Reply-To: <188381@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#issuecomment-1237044021
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with m68k too, like @trofi suggested, and after some time cross-compiling, it seems to work:

```
minijackson@machine ~ % LOCALE_ARCHIVE_2_27=/nix/store/...-glibc-locales-m68k-unknown-linux-gnu-2.35-163/lib/locale/locale-archive  qemu-m68k /nix/store/...-glibc-m68k-unknown-linux-gnu-2.35-163-bin/bin/locale
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME=en_DK.UTF-8
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=

minijackson@machine ~ % LOCALE_ARCHIVE_2_27=/nix/store/...-glibc-locales-m68k-unknown-linux-gnu-2.35-163/lib/locale/locale-archive  qemu-m68k /nix/store/...-glibc-m68k-unknown-linux-gnu-2.35-163-bin/bin/locale -a
# ...
# Lots of locales
# ...
```

:tada:
