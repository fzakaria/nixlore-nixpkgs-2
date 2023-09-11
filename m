From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add optional `phpSrc` attribute
Date: Mon, 11 Sep 2023 20:25:34 +0000
Message-ID: <254556.rc1322038675@nixpkgs.nixlore.dev>
In-Reply-To: <254556.rc1322031883@nixpkgs.nixlore.dev>
References: <254556@nixpkgs.nixlore.dev> <254556.rc1322031883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254556#discussion_r1322038675
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -278,6 +285,10 @@ let
>                substituteInPlace configure --replace "-lstdc++" "-lc++"
>              '';
>  
> +          preInstall = ''
> +            cp -f ${pearInstallPhar} ./pear/install-pear-nozlib.phar

This is mandatory when building PHP from source. I haven't found a better way to do this, do you have a better idea?
When PHP release maintainers are doing a distribution, they run the script [`makedist`](https://github.com/php/php-src/blob/master/scripts/dev/makedist) that download that file using `wget`.
