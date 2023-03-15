From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Wed, 15 Mar 2023 14:01:12 +0000
Message-ID: <207359.rc1137126746@nixpkgs.nixlore.dev>
In-Reply-To: <207359.rc1059642078@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.rc1059642078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1137126746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/strings/default.nix b/pkgs/development/octave-modules/strings/default.nix
> @@ -14,8 +16,12 @@ buildOctavePackage rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
>    buildInputs = [
> -    pcre
> +    pcre pcre2

It seems that if pcre2 is used, it's enough. Also according to `news strings`.
