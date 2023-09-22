From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.gvariant: make the tests really work
Date: Fri, 22 Sep 2023 23:49:57 +0000
Message-ID: <256743.rc1334885553@nixpkgs.nixlore.dev>
In-Reply-To: <256743.patch.b37905e1bb20@nixpkgs.nixlore.dev>
References: <256743@nixpkgs.nixlore.dev> <256743.patch.b37905e1bb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256743#discussion_r1334885553
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/gvariant.nix b/lib/tests/modules/gvariant.nix
> @@ -1,44 +1,36 @@
> [...]
> +  };
>  
>    config = {
> -    examples = with gvariant;
> -      mkMerge [
> -        { bool = true; }
> +    examples = with lib.gvariant;
> +      lib.mkMerge [

Since we are no longer testing the merging functionality, we can just drop the `mkMerge` and use a single big attribute.

Ideally, we would keep testing merging though (especially for arrays and dictionaries). Even nicer would be also testing the failures to merge but that is harder.
