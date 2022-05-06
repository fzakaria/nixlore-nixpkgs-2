From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Fri, 06 May 2022 05:00:52 +0000
Message-ID: <170355.rc866490744@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc865750085@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc865750085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r866490744
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -11,32 +11,44 @@
> [...]
> +        sparseCheckout = ''
> +          unhinted/otf
> +          unhinted/variable-ttf
> +        '';
> +        hash = "sha256-7Jzo7402CiOcn2q++zbAzn2tP/y2x7QJuwjcP1NoyLQ=";
>        };
>  
> +      analyzeScan = ./analyze_scan.py;

It reads all the font information from fc-scan and figures out which fonts are included in the variable fonts and which aren't and need the OTF version.
