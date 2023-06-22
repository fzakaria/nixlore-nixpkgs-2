From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Thu, 22 Jun 2023 10:24:01 +0000
Message-ID: <239151.rc1238325431@nixpkgs.nixlore.dev>
In-Reply-To: <239151.rc1238320311@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.rc1238320311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1238325431
X-GitHub-Login: jtojnar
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

You could just set it to `null`. And having the `hash` argument optional will fail earlier, saving developer’s time, and produce a more informative trace.
