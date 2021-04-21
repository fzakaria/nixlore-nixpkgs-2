From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 15:51:25 +0000
Message-ID: <119816.rc617674790@nixpkgs.nixlore.dev>
In-Reply-To: <119816.rc617667541@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev> <119816.rc617667541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#discussion_r617674790
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -20,21 +35,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  makeFlags = [ "PREFIX=$(out)" ]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ]
>      ++ lib.optional withIcons [ "O_ICONS=1" ]
>      ++ lib.optional withNerdIcons [ "O_NERD=1" ];
>  
> -  # shell completions
>    postInstall = ''

Applied.
