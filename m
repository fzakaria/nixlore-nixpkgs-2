From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildGoModule: make the vendor fetcher error if it is empty
Date: Sat, 04 Feb 2023 12:41:00 +0000
Message-ID: <212024.rc1096532077@nixpkgs.nixlore.dev>
In-Reply-To: <212024.rc1096531319@nixpkgs.nixlore.dev>
References: <212024@nixpkgs.nixlore.dev> <212024.rc1096531319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212024#discussion_r1096532077
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -145,6 +145,11 @@ let
>        cp -r --reflink=auto vendor $out
>      ''}
>  
> +      if ! [ "$(ls -A $out)" ]; then
> +        echo "vendor folder is not needed, please set 'vendorHash = null;' or 'vendorSha256 = null;' in your expression"

But I'm actually unsure if it's an improvement, I like yours as well.
