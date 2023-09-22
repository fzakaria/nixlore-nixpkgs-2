From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Fri, 22 Sep 2023 21:26:31 +0000
Message-ID: <254801.rc1334828276@nixpkgs.nixlore.dev>
In-Reply-To: <254801.rc1333409092@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.rc1333409092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1334828276
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rhash/dont-fail-ln.patch b/pkgs/tools/security/rhash/dont-fail-ln.patch
> @@ -0,0 +1,8 @@
> +--- a/librhash/Makefile
> ++++ b/librhash/Makefile
> +@@ -32,1 +32,1 @@
> +-	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ)
> ++	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) || true
> +@@ -180,1 +180,1 @@
> +-	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ)
> ++	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ) || true

This is a hackfix for an issue that will be fixed in the next version of rhash. I believe this is the relevant issue: https://github.com/rhash/RHash/issues/246
