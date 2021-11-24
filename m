From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 18:26:48 +0000
Message-ID: <126411.rc756334684@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.dcc573442cfb@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.dcc573442cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756334684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/0001-TargetConditionals.patch b/pkgs/misc/cups/0001-TargetConditionals.patch
> @@ -0,0 +1,29 @@
> [...]
> +  */
> +
> +-#include <config.h>			/* CUPS configuration header */
> ++#ifdef __APPLE__
> ++#  include <xcode/config.h>		/* CUPS configuration header macOS */
> ++#else
> ++#  include <config.h>			/* CUPS configuration header */
> ++#endif /* __APPLE__ */

This should probably be upstreamed.

Wasn't created cups created originally for apple?
