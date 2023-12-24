From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 13:06:49 +0000
Message-ID: <246923.rc1435823102@nixpkgs.nixlore.dev>
In-Reply-To: <246923.rc1435820399@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.rc1435820399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1435823102
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -5,59 +5,191 @@ let
> [...]
>  
> -in {
> +  toMandocOutput = output: lib.concatLines (
> +    lib.mapAttrsToList
> +      (
> +        name: value:
> +          if lib.isString value then "output ${name} ${value}"
> +          else if lib.isInt value || lib.isPath value then "output ${name} ${builtins.toString value}"

Oh, thanks! I happened to encounter a similar problem two days ago, and I thought I needed to use some kinds of built-in functions to convert it.
