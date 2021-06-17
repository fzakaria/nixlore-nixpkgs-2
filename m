From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform_0_{12,13,14,15}: help users upgrade
Date: Thu, 17 Jun 2021 12:39:17 +0000
Message-ID: <127203.rc653524849@nixpkgs.nixlore.dev>
In-Reply-To: <127203.patch.e95442a5fe6e@nixpkgs.nixlore.dev>
References: <127203@nixpkgs.nixlore.dev> <127203.patch.e95442a5fe6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127203#discussion_r653524849
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -818,10 +818,19 @@ mapAliases ({
>    telepathy_salut = telepathy-salut; # added 2018-02-25
>    telnet = inetutils; # added 2018-05-15
>    terraform_1_0_0 = terraform_1_0; # added 2021-06-15
> -  terraform_0_12 = throw "terraform 0.12 has been removed"; # added 2021-06-15
> -  terraform_0_13 = throw "terraform 0.13 has been removed"; # added 2021-06-15
> -  terraform_0_14 = throw "terraform 0.14 has been removed"; # added 2021-06-15
> -  terraform_0_15 = throw "terraform 0.15 has been removed"; # added 2021-06-15
> +  terraform_0_12 = throw ''

Why do we have two different flavors of throws here? Why shouldn't a user of 0.14 receive the nice error message?
