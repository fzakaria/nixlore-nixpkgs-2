From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 14:09:44 +0000
Message-ID: <120440.rc625112413@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619570508@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625112413
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -43,7 +54,7 @@ in
>        '';
>      };
>  
> -    services.radicale.config = mkOption {
> +    config = mkOption {

The problem with this is that third-party modules can't rely on `settings`. Every module that wants to read or write `settings` options has the chance to not work in case the user doesn't use `settings`. And it's even worse: A third-party module writing to `settings` makes the `settings == {}` check fail, meaning the users `config` option gets ignored! Because of this I think it might be better to actually remove this option.
