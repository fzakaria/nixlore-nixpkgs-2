From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: 1.5.0 -> 1.9.0
Date: Tue, 10 May 2022 22:33:48 +0000
Message-ID: <172336.rc869728711@nixpkgs.nixlore.dev>
In-Reply-To: <172336@nixpkgs.nixlore.dev>
References: <172336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172336#discussion_r869728711
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/makefile.patch b/pkgs/applications/virtualization/libnvidia-container/makefile.patch
> @@ -0,0 +1,75 @@
> [...]
> +-	$(INSTALL) -m 644 $(LIB_STATIC) $(DESTDIR)$(libdir)
> + 	$(INSTALL) -m 755 $(LIB_SHARED) $(DESTDIR)$(libdir)
> + 	$(LN) -sf $(LIB_SONAME) $(DESTDIR)$(libdir)/$(LIB_SYMLINK)
> + ifeq ($(WITH_NVCGO), yes)
> +-	$(INSTALL) -m 755 $(DEPS_DIR)$(libdir)/$(LIBGO_SHARED) $(DESTDIR)$(libdir)
> + 	$(LN) -sf $(LIBGO_SONAME) $(DESTDIR)$(libdir)/$(LIBGO_SYMLINK)
> + endif
> + 	$(LDCONFIG) -n $(DESTDIR)$(libdir)

Could this patch be replaced with a call to `substituteAllInPlace` in `postPatch`?
