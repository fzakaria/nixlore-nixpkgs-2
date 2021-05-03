From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 14:43:04 +0000
Message-ID: <120440.rc625135790@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619570508@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625135790
X-GitHub-Login: dotlambda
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

> And it's even worse: A third-party module writing to `settings` makes the `settings == {}` check fail, meaning the users `config` option gets ignored! Because of this I think it might be better to actually remove this option.

That's not true: If both `config` and `settings` are set an assertion is triggerred.
Nevertheless, I'm all in favor of removing `config` but it might make sense to first mark it as deprecated using `lib.warn`.
