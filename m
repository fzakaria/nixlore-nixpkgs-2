From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option changeMaxTootChars
Date: Sat, 13 Mar 2021 05:28:00 +0000
Message-ID: <116104.rc593612128@nixpkgs.nixlore.dev>
In-Reply-To: <116104.rc593510576@nixpkgs.nixlore.dev>
References: <116104@nixpkgs.nixlore.dev> <116104.rc593510576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116104#discussion_r593612128
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -216,6 +217,12 @@ in {
>          default = true;
>        };
>  
> +      changeMaxTootChars = lib.mkOption {
> +        description = "Change maximum allowed character count. Default 500 character count.";
> +        type = lib.types.nullOr lib.types.int;
> +        default = null;

The `MAX_TOOT_CHARS` parameter is responsible for the number of characters. If it is not in the variables, then the `MAX_CHARS` value will be by default - 500 characters.
