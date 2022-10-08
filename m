From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.5.3 -> 3.6.0
Date: Sat, 08 Oct 2022 13:33:08 +0000
Message-ID: <194800.rc990642971@nixpkgs.nixlore.dev>
In-Reply-To: <194800.rc989444076@nixpkgs.nixlore.dev>
References: <194800@nixpkgs.nixlore.dev> <194800.rc989444076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194800#discussion_r990642971
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21231,9 +21231,10 @@ with pkgs;
> [...]
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_4
> -    libressl_3_5;
> +    libressl_3_5
> +    libressl_3_6;
>  
> -  libressl = libressl_3_5;
> +  libressl = libressl_3_6;

This does manage to build every dependent package and this _is_ for "unstable".

I'm probably more afraid of us forgetting to bump the default version before 22.11 and having to support/patch 3.5 for another 6 months.
