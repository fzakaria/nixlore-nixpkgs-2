From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Sat, 14 Oct 2023 15:44:33 +0000
Message-ID: <260902.rc1359458819@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1359458819
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/Makefile.patch b/pkgs/misc/preload/Makefile.patch
> @@ -0,0 +1,67 @@
> [...]
> +-	test -z "$(logdir)" || $(MKDIR_P) "$(DESTDIR)$(logdir)"
> +-	@list='$(log_DATA)'; for p in $$list; do \
> +-	  if test -f "$$p"; then d=; else d="$(srcdir)/"; fi; \
> +-	  f=$(am__strip_dir) \
> +-	  echo " $(logDATA_INSTALL) '$$d$$p' '$(DESTDIR)$(logdir)/$$f'"; \
> +-	  $(logDATA_INSTALL) "$$d$$p" "$(DESTDIR)$(logdir)/$$f"; \
> +-	done
> ++install-logDATA:

Could you add comments about the reason of these removals in the patch?
