From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connmanMinimal: fix cross
Date: Thu, 04 Nov 2021 06:37:03 +0000
Message-ID: <144512.rc742569479@nixpkgs.nixlore.dev>
In-Reply-To: <144512.rc742568149@nixpkgs.nixlore.dev>
References: <144512@nixpkgs.nixlore.dev> <144512.rc742568149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144512#discussion_r742569479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -67,16 +67,17 @@ stdenv.mkDerivation rec {
> [...]
> +  ;
>  
>    nativeBuildInputs = [
>      pkg-config
>      file
>    ]
>      ++ optionals (enablePolkit) [ polkit ]
>      ++ optionals (enablePptp) [ pptp ppp ]

Now I noticed you fixed the cross compilation of `connmanMinimal` which doesn't enable these features by default. Perhaps that can be handled in the future. Could you please @alyssais make the commit message a bit more informative?
