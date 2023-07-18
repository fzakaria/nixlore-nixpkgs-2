From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 16:45:50 +0000
Message-ID: <244187.rc1267045448@nixpkgs.nixlore.dev>
In-Reply-To: <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267045448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -738,6 +738,41 @@ rec {
>      sets:
>      zipAttrsWith (name: values: values) sets;
>  
> +  /* Merge a list of attribute sets together using the `//` operator.
> +  In case of duplicate attributes, values from later list elements take precedence over earlier ones.
> +  The result is the same as `foldl mergeAttrs { }`, but the performance is better.

```suggestion
  The result is the same as `foldl mergeAttrs { }`, but the performance is better for large inputs.
```

A claim about small inputs would require a microbenchmark, which could be done if someone is interested.
