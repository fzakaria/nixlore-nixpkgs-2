From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Fri, 24 Dec 2021 14:44:44 +0000
Message-ID: <150771.rc775032310@nixpkgs.nixlore.dev>
In-Reply-To: <150771.r839940632@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.r839940632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r775032310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +        transformedValue =
> +          if listToValue != null
> +          then
> +            lib.mapAttrs (key: val:
> +              if lib.isList val then listToValue val else val
> +            ) value
> +          else value;
> +      in pkgs.writeText name (lib.generators.toKeyValue (removeAttrs args ["listToValue"]) transformedValue);

Looks reasonable. Could you add some test cases to `pkgs/pkgs-lib/tests/formats.nix`, at least for each of the parameter combinations.
