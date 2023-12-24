From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 14:00:54 +0000
Message-ID: <246923.rc1435830624@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1435830624
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -5,59 +5,191 @@ let
> [...]
> +  toMandocOutput = output: lib.concatLines (
> +    lib.mapAttrsToList
> +      (
> +        name: value:
> +          if lib.isString value || lib.isPath value then "output ${name} ${value}"
> +          else if lib.isInt value then "output ${name} ${builtins.toString value}"
> +          else if lib.isBool value then lib.optionalString value "output ${name}"
> +          else throw "Unrecognized value type ${builtins.typeOf value} of key ${name} in mandoc output settings"

I think you need to add a case for `null` as well, don't you? In that case no output directive should be created, right?
