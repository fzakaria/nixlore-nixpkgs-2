From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.6.3 -> 3.6.4
Date: Mon, 06 Jul 2020 05:42:10 +0000
Message-ID: <92105.r442786392@nixpkgs.nixlore.dev>
In-Reply-To: <92105@nixpkgs.nixlore.dev>
References: <92105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92105#pullrequestreview-442786392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

> 2020-06-15  Akim Demaille  <akim.demaille@gmail.com>
>
> 	version 3.6.4
> 	* NEWS: Record release date.
>
> 2020-06-15  Akim Demaille  <akim.demaille@gmail.com>
>
> 	glr.cc: don't leak glr.c/glr.cc scaffolding to the user
> 	Until we have a decent reimplementation of glr.cc, we have to use
> 	tricks to shoehorn C++ symbols to the C engine of glr.c.  Some of them
> 	are done via #define.  Unfortunately in Bison 3.6 some of these we
> 	done in the header file, which broke valid user code.
>
> 	Reported by Egor Pugin.
> 	https://lists.gnu.org/r/bug-bison/2020-06/msg00003.html
>
> 	* data/skeletons/glr.cc: Stop playing tricks with b4_pre_epilogue.
> 	(b4_glr_cc_setup, b4_glr_cc_cleanup): New.
> 	Much cleaner way to instal glr.cc's scaffolding around glr.c.
> 	* data/skeletons/glr.c: Adjust to use them.
>
> 2020-06-03  Akim Demaille  <akim.demaille@gmail.com>
>
> 	maint: post-release administrivia
> 	* NEWS: Add header line for next release.
> 	* .prev-version: Record previous version.
> 	* cfg.mk (old_NEWS_hash): Auto-update.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
