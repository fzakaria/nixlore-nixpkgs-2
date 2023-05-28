From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: fix secrets option optional
Date: Sun, 28 May 2023 10:35:27 +0000
Message-ID: <234439.rc1208500196@nixpkgs.nixlore.dev>
In-Reply-To: <234439.patch.2ae924391df0@nixpkgs.nixlore.dev>
References: <234439@nixpkgs.nixlore.dev> <234439.patch.2ae924391df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234439#discussion_r1208500196
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -335,12 +335,13 @@ in {
>        };
>  
>        secrets = lib.mkOption {
> -        type = lib.types.path;
> +        type = with types; nullOr path;

I'd either name it singular secret and only support one secrets file (like it's currently implemented) or make it plural and of type `listOf path` (`serviceConfig.EnvironmentFile` happily accepts a list). I personally would prefer the second option.
