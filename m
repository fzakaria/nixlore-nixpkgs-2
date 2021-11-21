From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: fix non-existing libunistring include path
Date: Sun, 21 Nov 2021 21:06:54 +0000
Message-ID: <146871.rc753854255@nixpkgs.nixlore.dev>
In-Reply-To: <146871.patch.2bd3cb67b76e@nixpkgs.nixlore.dev>
References: <146871@nixpkgs.nixlore.dev> <146871.patch.2bd3cb67b76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146871#discussion_r753854255
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -110,7 +110,7 @@ builder rec {
>    + ''
>      sed -i "$out/lib/pkgconfig/guile"-*.pc    \
>          -e "s|-lunistring|-L${libunistring}/lib -lunistring|g ;
> -            s|^Cflags:\(.*\)$|Cflags: -I${libunistring}/include \1|g ;
> +            s|^Cflags:\(.*\)$|Cflags: -I${libunistring.dev}/include \1|g ;

Thanks! I think the same needs to be done for Guile 2.0 and 2.2 as well
