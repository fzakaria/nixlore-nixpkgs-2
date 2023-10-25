From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Wed, 25 Oct 2023 20:26:53 +0000
Message-ID: <259065.rc1372289898@nixpkgs.nixlore.dev>
In-Reply-To: <259065.rc1369885196@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.rc1369885196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372289898
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -638,4 +638,66 @@ rec {
> [...]
> +        # TODO: Have a `lib.lists.commonPrefixLength` function such that we don't need the list allocation from commonPrefix here
> +        length (
> +          commonPrefix
> +            fileset1._internalBaseComponents
> +            fileset2._internalBaseComponents
> +        );
> +
> +      # The filesetTree's need to have the same base path in order to be able to compute the difference between them.

Ah yeah, it will error for different filesystem roots, there's a comment on this in the comments for `_difference`:

```
# The filesets must already be coerced and validated to be in the same filesystem root.
```

The public `difference` function passes its arguments through `_coerceMany`, which checks against this, before calling the internal one.
