From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 13:41:51 +0000
Message-ID: <246923.rc1435828133@nixpkgs.nixlore.dev>
In-Reply-To: <246923.rc1435820501@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.rc1435820501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1435828133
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
> +          if lib.isString value then "output ${name} ${value}"
> +          else if lib.isInt value || lib.isPath value then "output ${name} ${builtins.toString value}"
> +          else if value == true then "output ${name}"
> +          else ""

Yes, but I'd expect the module system type checker to fail first (with a helpful message), so this should only fire if there's a bug in the module. Maybe you can try when making the change.
