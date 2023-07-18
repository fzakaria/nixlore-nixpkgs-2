From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 21:02:09 +0000
Message-ID: <244187.rc1267302834@nixpkgs.nixlore.dev>
In-Reply-To: <244187.rc1267155722@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.rc1267155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267302834
X-GitHub-Login: roberth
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

Probably `//` or `foldl` are slightly faster than `mergeAttrList` if you have millions of invocations on lists of up to 3 items, but I don't think there's anything reliable we can say about such a case. All we know reliably is about large inputs.
Let's keep it simple.
