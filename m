From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Improve module conflict error messages
Date: Thu, 09 Feb 2023 07:58:54 +0000
Message-ID: <215455.rc1101092553@nixpkgs.nixlore.dev>
In-Reply-To: <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
References: <215455@nixpkgs.nixlore.dev> <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215455#discussion_r1101092553
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -184,18 +184,23 @@ rec {
> [...]
> -      throw "The option `${showOption loc}' is defined multiple times.\n${message}\nDefinition values:${showDefs defs}";
> +      throw "The option `${showOption loc}' is defined multiple times while it's expected to be unique.\n${message}\nDefinition values:${showDefs defs}";
>  
>    /* "Merge" option definitions by checking that they all have the same value. */
>    mergeEqualOption = loc: defs:
> +    let
> +      suggestion = ''
> +        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.

It wouldn't be clear to me what mkDefault does. Might be good to refer to the manual, though the manual also doesn't really explain this. Maybe add a link and then the manual could be fixed in a future PR?

https://nixos.org/manual/nixos/stable/#sec-option-definitions-setting-priorities
