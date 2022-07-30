From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Sat, 30 Jul 2022 09:04:19 +0000
Message-ID: <183904.c1200120890@nixpkgs.nixlore.dev>
In-Reply-To: <183904@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#issuecomment-1200120890
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To not have to unpack the gblic source it's possible to use `locale(1)` to query information about the supported locales like so:
```
$ env -i LANG=eo LOCALE_ARCHIVE=/nix/store/sd99if8qnvhg8jnkd09ck5b2k3m5wd6d-glibc-locales-2.34-210/lib/locale/locale-archive locale -k identification-codeset
identification-codeset="UTF-8"
```

The `indentification-codeset` is what's used for the output of `locale -va`:
```
    title | Esperanto language locale
    email | debian-esperanto@lists.debian.org
 language | Esperanto
 revision | draft
     date | 2016-06-10
  codeset | UTF-8
```
