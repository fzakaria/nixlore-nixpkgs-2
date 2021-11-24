From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 18:31:30 +0000
Message-ID: <126411.rc756337591@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc756334684@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc756334684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756337591
X-GitHub-Login: toonn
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

Yes, the problem is that we don't use an Xcode build environment, which is probably a project assumption when building for macOS. So I'm not sure this is upstreamable.
