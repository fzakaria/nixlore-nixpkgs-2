From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Mon, 22 Nov 2021 18:56:49 +0000
Message-ID: <147027.rc754554473@nixpkgs.nixlore.dev>
In-Reply-To: <147027.patch.532cd57bda7d@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev> <147027.patch.532cd57bda7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#discussion_r754554473
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21002,10 +21002,12 @@ with pkgs;
> [...]
>    nginxMainline = callPackage ../servers/http/nginx/mainline.nix {
>      zlib = zlib-ng.override { withZlibCompat = true; };
> +    withKTLS = true;
>      withPerl = false;
>      # We don't use `with` statement here on purpose!
>      # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
>      modules = [ nginxModules.dav nginxModules.moreheaders ];
> +    openssl = openssl_3_0;

`nginxMainline` already uses `openssl_3_0` since ffa6cb97ff76a25489e83ba409e4a0c7dbbfd93c
