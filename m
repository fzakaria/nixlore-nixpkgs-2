From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 06 Jan 2021 14:38:15 +0000
Message-ID: <92708.rc552670780@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc551939885@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc551939885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r552670780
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

I couldn't make it work with makeFlags, but it works if I export it in preInstall.
