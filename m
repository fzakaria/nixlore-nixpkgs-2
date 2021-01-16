From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 18:03:22 +0000
Message-ID: <109553.rc558986931@nixpkgs.nixlore.dev>
In-Reply-To: <109553.rc558984357@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.rc558984357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558986931
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -111,17 +153,51 @@ let
> [...]
> +          };
>          });
>  
>        create-elm-app = patchNpmElm (patchBinwrap [elmi-to-json]
> -        nodePkgs.create-elm-app);
> +        nodePkgs.create-elm-app) // {
> +          meta = with stdenv.lib; {
> +            description = "Create Elm apps with no build configuration.";

thanks I missed this one. One thing I did to the original taglines taken from upstream was to remove `.` if it was single sentence :+1:
