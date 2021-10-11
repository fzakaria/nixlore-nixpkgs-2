From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: add attrsRec type
Date: Mon, 11 Oct 2021 20:46:56 +0000
Message-ID: <141274.rc726558396@nixpkgs.nixlore.dev>
In-Reply-To: <141274.rc726508995@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev> <141274.rc726508995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274#discussion_r726558396
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -344,6 +345,14 @@ rec {
>        emptyValue = { value = {}; };
>      };
>  
> +    attrsRec = mkOptionType {
> +      name = "attrs";
> +      description = "attribute set (merged recursively)";
> +      check = isAttrs;
> +      merge = loc: foldl' (res: def: recursiveUpdate res def.value) {};

I guess `attrsOf anything` is the way to do it here then, and this pull request can be scrapped?
