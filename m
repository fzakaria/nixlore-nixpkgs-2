From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: avoid unreliable parallel building
Date: Sun, 13 Aug 2023 09:49:02 +0000
Message-ID: <248747.c1676301670@nixpkgs.nixlore.dev>
In-Reply-To: <248747@nixpkgs.nixlore.dev>
References: <248747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248747#issuecomment-1676301670
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand the failure mode here: it's probably a bug in gettext's way to regenerate `.po` files in a recursive make.

To trigger the failure one needs a few factors
- out-of-date `.po` file (in our case these are `de.po`)
- 2 generated `.po` files (in our case these are `de_CH.po` and `de@hebrew.po`)
- generated `.po` files have an out-of-date `.po` file in it's prerequisites (in our case those are in `po/Rules-translit` and `po/Rules-swiss`)

`po/Rules-translit` and `po/Rules-swiss` define auto-generated files as:
```Makefile
de@hebrew.po-create: de.po hebrew.sed
        LC_ALL=C $(MSGFILTER) -i $< -o $(srcdir)/de@hebrew.po sed -f $(srcdir)/hebrew.sed
# ...
de_CH.po-create: de.po swiss.sed
        LC_ALL=C.UTF-8 $(MSGFILTER) -i $< -o $(srcdir)/de_CH.po sed -f $(srcdir)/swiss.sed
```
If the make would be non-recursive you would expect the following sequence of actions (good):
- `de.po` gets updated once with `msgmerge --update  --lang=de de.po grub.pot`
- updated `de.po` used to update `de_CH.po` and `de@hebrew.po`
- build finishes

In our recursive case (bad):
- both `de_CH.po` and `de@hebrew.po` are spawned in a separate `make` call
- each of the make calls notices that `de.po` is outdated, runs `msgmerge --update  --lang=de de.po grub.pot`
- one of the `make` processes corrupts `de.po` by writing an incomplete file
- another `make` reads incompletel `de.po` and bails out

`po/Makefile` spawns one `make` per `.po` target:
```Makefile
# This target rebuilds a PO file if $(DOMAIN).pot has changed.
# Note that a PO file is not touched if it doesn't need to be changed.
$(POFILES): $(srcdir)/$(DOMAIN).pot
        @lang=`echo $@ | sed -e 's,.*/,,' -e 's/\.po$$//'`; \
        if test -f "$(srcdir)/$${lang}.po"; then \
          test "$(srcdir)" = . && cdcmd="" || cdcmd="cd $(srcdir) && "; \
          echo "$${cdcmd}$(MSGMERGE_UPDATE) $(MSGMERGE_OPTIONS) --lang=$${lang} $${lang}.po $(DOMAIN).pot"; \
          cd $(srcdir) \
            && { case `$(MSGMERGE_UPDATE) --version | sed 1q | sed -e 's,^[^0-9]*,,'` in \
                   '' | 0.[0-9] | 0.[0-9].* | 0.1[0-7] | 0.1[0-7].*) \
                     $(MSGMERGE_UPDATE) $(MSGMERGE_OPTIONS) $${lang}.po $(DOMAIN).pot;; \
                   *) \
                     $(MSGMERGE_UPDATE) $(MSGMERGE_OPTIONS) --lang=$${lang} $${lang}.po $(DOMAIN).pot;; \
                 esac; \
               }; \
        else \
          $(MAKE) $${lang}.po-create; \
        fi
```
There are many ways to work around parallel build failure.

I think it's main trigger on `nixpkgs` side is due to changes in `.po` files caused by running bootstrap `gnulib` bits.
