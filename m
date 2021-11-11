From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Thu, 11 Nov 2021 12:58:54 +0000
Message-ID: <145039.rc747478358@nixpkgs.nixlore.dev>
In-Reply-To: <145039.rc744550821@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev> <145039.rc744550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r747478358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoxy/default.nix b/pkgs/development/libraries/epoxy/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +, libX11
>  }:
>  
> -with lib;
> +let
> +  inherit (lib) getLib optional optionalString;
>  
> +in

I don't think that is comparable. pkgs is mainly not passed in because overwriting a single package in it is a quite expensive operation. Because we never overwrite anything in lib we can pass it in as is.
