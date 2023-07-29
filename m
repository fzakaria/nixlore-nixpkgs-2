From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales: locale-archive not reproducible
Date: Sat, 29 Jul 2023 13:23:11 +0000
Message-ID: <245360.c1656729577@nixpkgs.nixlore.dev>
In-Reply-To: <245360@nixpkgs.nixlore.dev>
References: <245360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245360#issuecomment-1656729577
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a bit of logging:

```diff
--- a/localedata/Makefile
+++ b/localedata/Makefile
@@ -465,6 +465,9 @@ define build-one-locale
        echo -n `echo $$locale | sed 's/\([^\@]*\)\(\@.*\)*/\2/'`; \
        echo -n '...'; \
        input=`echo $$locale | sed 's/\([^.]*\)[^@]*\(.*\)/\1\2/'`; \
+       echo $(LOCALEDEF) $$flags --alias-file=../intl/locale.alias \
+                    -i locales/$$input -f charmaps/$$charset \
+                    $(addprefix --prefix=,$(install_root)) $$locale; \
        $(LOCALEDEF) $$flags --alias-file=../intl/locale.alias \
                     -i locales/$$input -f charmaps/$$charset \
                     $(addprefix --prefix=,$(install_root)) $$locale \
```

here are the commands used to populate locale archive:

```
I18NPATH=. GCONV_PATH=/build/build/iconvdata LC_ALL=C localedef --little-endian --prefix=/build --alias-file
=../intl/locale.alias -i locales/zh_SG -f charmaps/UTF-8 zh_SG.UTF-8
```

It's a bit worrying that `--no-archive` flag is not passed there. It probably means we do update `locale-archive` in multiple processes.
