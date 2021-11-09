From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Tue, 09 Nov 2021 03:24:22 +0000
Message-ID: <145039.rc745260175@nixpkgs.nixlore.dev>
In-Reply-To: <145039.rc744550821@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev> <145039.rc744550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r745260175
X-GitHub-Login: peterhoeg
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

Just like we define our inputs to our calls to `mkDerivation` instead of passing in `pkgs`, being specific about what we use from `lib` is a Nice-Thing(tm).
