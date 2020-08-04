From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add goDeps handling to go-modules.
Date: Tue, 04 Aug 2020 07:06:49 +0000
Message-ID: <94585.rc464843377@nixpkgs.nixlore.dev>
In-Reply-To: <94585.patch.12905151e1c1@nixpkgs.nixlore.dev>
References: <94585@nixpkgs.nixlore.dev> <94585.patch.12905151e1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94585#discussion_r464843377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -88,6 +130,15 @@ let
> [...]
>  
> +      if [ ${proxyCommand} != "false" ]; then 
> +        export GOSUMDB=off
> +        rm -rf go.sum
> +        mkdir source
> +        ${depCommand}
> +        ${proxyCommand} &
> +        export "GOPROXY=http://localhost:8080"

This will cause trouble if no sandbox is used because 8080 will be bound twice.
