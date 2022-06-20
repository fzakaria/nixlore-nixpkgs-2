From: "tervis-unikie" <tervis-unikie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Mon, 20 Jun 2022 12:37:39 +0000
Message-ID: <174266.rc901616424@nixpkgs.nixlore.dev>
In-Reply-To: <174266.rc901570100@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev> <174266.rc901570100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#discussion_r901616424
X-GitHub-Login: tervis-unikie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/0001-Depend-on-.a-instead-of-.so-when-building-static.patch b/pkgs/development/compilers/dtc/0001-Depend-on-.a-instead-of-.so-when-building-static.patch
> @@ -0,0 +1,101 @@
> [...]
> +@@ -25,6 +25,10 @@ WARNINGS = -Wall -Wpointer-arith -Wcast-qual -Wnested-externs -Wsign-compare \
> + 	-Wstrict-prototypes -Wmissing-prototypes -Wredundant-decls -Wshadow
> + CFLAGS = -g -Os $(SHAREDLIB_CFLAGS) -Werror $(WARNINGS) $(EXTRA_CFLAGS)
> +
> ++ifeq ($(STATIC_BUILD),1)
> ++	CFLAGS += -static
> ++endif
> ++

It's not absolutely necessary when -static is already given in EXTRA_CFLAGS, which seems to be the case when building pkgsStatic.dtc
