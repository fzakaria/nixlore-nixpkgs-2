From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: Add python unrardll
Date: Tue, 22 Sep 2020 15:08:56 +0000
Message-ID: <98430.rc492813546@nixpkgs.nixlore.dev>
In-Reply-To: <98430.patch.2e73a9ab84cd@nixpkgs.nixlore.dev>
References: <98430@nixpkgs.nixlore.dev> <98430.patch.2e73a9ab84cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98430#discussion_r492813546
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -99,7 +99,7 @@ mkDerivation rec {
>        sip
>        # the following are distributed with calibre, but we use upstream instead
>        odfpy
> -    ]
> +    ] ++ lib.optional (unrarSupport) unrardll

This PR won't fix the issue if unrarSupport is `false` by default.
