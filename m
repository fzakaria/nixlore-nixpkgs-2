From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 14 Jan 2022 18:42:05 +0000
Message-ID: <126769.rc785073417@nixpkgs.nixlore.dev>
In-Reply-To: <126769.rc785055766@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.rc785055766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r785073417
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -68,7 +68,19 @@ let
> [...]
>      };
> -  allUserModules = modules ++ legacyModules;
> +
> +  allUserModules =
> +    let
> +      # Add the invoking file as error message location for modules
> +      # that don't have their own locations; presumably inline modules.
> +      modulesLocation = builtins.unsafeGetAttrPos "modules" evalConfigArgs;

Done, and tested
