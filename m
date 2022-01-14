From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 14 Jan 2022 18:13:06 +0000
Message-ID: <126769.rc785055766@nixpkgs.nixlore.dev>
In-Reply-To: <126769.patch.5ab62e17b510@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.patch.5ab62e17b510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r785055766
X-GitHub-Login: roberth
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

You could make `modulesLocation` a parameter (in `evalConfigArgs`) so the caller of this file can control this behavior to
 - set it to a better value.
 - disable it if it already calls `setModuleDefaultLocation` by itself. 

A similar effect can already be achieved by only calling `setModuleDefaultLocation` first, as the innermost takes priority, but has the potential to create long-ish chains of imports that are unnecessary and do show up in a few module system error messages.
This is relevant for libraries and tools like NixOps that call NixOS for you and add modules of their own, invalidating the `modules` pos.
