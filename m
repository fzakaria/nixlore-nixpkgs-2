From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Thu, 04 May 2023 09:45:31 +0000
Message-ID: <229470.c1534430512@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1534430512
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the saillant bit is in `gcc/Makefile.in`:
```
install-info:: doc installdirs \
    $(DESTDIR)$(infodir)/cpp.info \
    $(DESTDIR)$(infodir)/gcc.info \
    $(DESTDIR)$(infodir)/cppinternals.info \
    $(DESTDIR)$(infodir)/gccinstall.info \
    $(DESTDIR)$(infodir)/gccint.info \
    lang.install-info

$(DESTDIR)$(infodir)/%.info: doc/%.info installdirs
    rm -f $@
    if [ -f $< ]; then \
      for f in $(<)*; do \
        realfile=`echo $$f | sed -e 's|.*/\([^/]*\)$$|\1|'`; \
        $(INSTALL_DATA) $$f $(DESTDIR)$(infodir)/$$realfile; \
        chmod a-x $(DESTDIR)$(infodir)/$$realfile; \
      done; \
    else true; fi
    -if $(SHELL) -c 'install-info --version' >/dev/null 2>&1; then \
      if [ -f $@ ]; then \
        install-info --dir-file=$(DESTDIR)$(infodir)/dir $@; \
      else true; fi; \
    else true; fi;
```
I guess the root cause of the issue is that the `$(DESTDIR)$(infodir)/%.info: doc/%.info installdirs:` rule does not only output to `$(DESTDIR)$(infodir)/%.info`, but also modifies `$(DESTDIR)$(infodir)/dir` as a side effect.

I guess we could restructure the Makefile to install the makefile in a deterministic order, but I wonder if parallelism in the install phase is useful at all for gcc - might be OK to disable it entirely?
