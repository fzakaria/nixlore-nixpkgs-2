From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Fri, 05 Aug 2022 06:08:50 +0000
Message-ID: <183613.rc938473678@nixpkgs.nixlore.dev>
In-Reply-To: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r938473678
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -63,174 +86,110 @@ in
>              default = "medium";
>              description = lib.mdDoc "The difficultly of the captcha to solve.";
>            };
> -        };
> -
> -        options.database.createLocally = mkEnableOption "creation of database on the instance";
>  
> +          options.database.createLocally = mkEnableOption "creation of database on the instance";

This should not be contained inside `options.captcha` (it was not like this before).
