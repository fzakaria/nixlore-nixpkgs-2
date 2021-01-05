From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Tue, 05 Jan 2021 22:38:45 +0000
Message-ID: <92708.rc552241437@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc551939885@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc551939885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r552241437
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/unbundle.diff b/pkgs/development/libraries/freeimage/unbundle.diff
> @@ -0,0 +1,611 @@
> [...]
> + include fipMakefile.srcs
> + 
> + # General configuration variables:
> +-DESTDIR ?= /
> +-INCDIR ?= $(DESTDIR)/usr/include
> +-INSTALLDIR ?= $(DESTDIR)/usr/lib
> ++INCDIR ?= $(out)/include
> ++INSTALLDIR ?= $(out)/lib

I decided not to do this since this wouldn't work for all targets. In Makefile.osx, `INCDIR` etc. are defined not using `?=` but just `=`, so the patch is necessary anyway, no?
