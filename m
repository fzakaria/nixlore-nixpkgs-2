From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 18:50:48 +0000
Message-ID: <244187.rc1267180263@nixpkgs.nixlore.dev>
In-Reply-To: <244187.rc1267155722@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.rc1267155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267180263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -738,6 +738,42 @@ rec {
>      sets:
>      zipAttrsWith (name: values: values) sets;
>  
> +  /*
> +    Merge a list of attribute sets together using the `//` operator.
> +    In case of duplicate attributes, values from later list elements take precedence over earlier ones.
> +    The result is the same as `foldl mergeAttrs { }`, but the performance is better for large inputs.

The performance is insignificant at that scale, no need to be concerned about that
