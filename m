From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Thu, 22 Jun 2023 10:20:43 +0000
Message-ID: <239151.rc1238322030@nixpkgs.nixlore.dev>
In-Reply-To: <239151.rc1238320311@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.rc1238320311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1238322030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -33,7 +33,7 @@ let
>      , jq
>  
>      , version
> -    , hash
> +    , hash ? ""

This is an opinionated change, I just found it odd to have an empty hash in the file 8.3.nix.

Anyway, if the `hash` value is empty, will nix will complain when building, so, this is the reason.
