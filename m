From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Thu, 20 Oct 2022 17:16:47 +0000
Message-ID: <194232.rc1000911638@nixpkgs.nixlore.dev>
In-Reply-To: <194232.patch.969a4732ff03@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.patch.969a4732ff03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1000911638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -61,12 +68,21 @@ mkDerivation rec {
> [...]
>      })
> +    # For Poppler 22.05
> +    # Base off of https://github.com/scribusproject/scribus/commit/8acd29e97813b9132e3b51b2f05e8fac65819ed7.patch
> +    ./poppler-22.09.0.patch
>    ];
>  
> +  postPatch = ''
> +    unix2dos scribus/plugins/import/pdf/slaoutput.cpp

Why is not it sufficient to make the third patch apply without converting everything else?
