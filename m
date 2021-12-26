From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: enable multiple paths per entry
Date: Sun, 26 Dec 2021 13:23:46 +0000
Message-ID: <152223.rc775241887@nixpkgs.nixlore.dev>
In-Reply-To: <152223.patch.f7ff512d6ddd@nixpkgs.nixlore.dev>
References: <152223@nixpkgs.nixlore.dev> <152223.patch.f7ff512d6ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152223#discussion_r775241887
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -16,8 +16,13 @@ let
> [...]
>  
> -      path = mkOption {
> +      name = mkOption {
>          type = types.str;
> +        internal = true;
> +      };
> +
> +      path = mkOption {

> Note that the double quotes around the first filename at the beginning of this section allows logrotate to rotate logs with spaces in the name. Normal shell quoting rules apply, with ', ", and \ characters supported. 

It might be worth mentioning that we are quoting entries now and what that implies (that the user should not).
