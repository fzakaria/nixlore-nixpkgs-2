From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 18:43:46 +0000
Message-ID: <96042.rc481354519@nixpkgs.nixlore.dev>
In-Reply-To: <96042.patch.20d491a317d9@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev> <96042.patch.20d491a317d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#discussion_r481354519
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -326,110 +326,15 @@ rec {
> [...]
> -      };
> +    # drop this in the future:
> +    loaOf =
> +      let msg =
> +        ''
> +          `types.loaOf` is deprecated and mixing list with attribute values
> +          is no longer possible; use only `types.attrsOf` instead.
> +          See https://git.io/JUvd1 for the motivation.

```suggestion
          `types.loaOf` has been removed and mixing lists with attribute values
          is no longer possible; please use `types.attrsOf` instead.
          See https://git.io/JUvd1 for the motivation.
```

Even though `types.loaOf` is aliased to `types.attrsOf` now, I still think this counts as being removed. However, if this wording isn't desired, I think at least the following minor changes should be included:

```suggestion
          `types.loaOf` is deprecated and mixing lists with attribute values
          is no longer possible; please use `types.attrsOf` instead.
          See https://git.io/JUvd1 for the motivation.
```
