From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 11:06:56 +0000
Message-ID: <209375.rc1069258549@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069258549
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +            null
> +            deconstructed;
> +          fallbackAbort =
> +            abort "lib.path.difference: This should never happen and indicates a bug! Some paths don't have the same filesystem root but it couldn't be found!";
> +        in seq trigger fallbackAbort;
> +
> +      goCommonAncestorLength = level:
> +        let headComponent = elemAt first.components level; in

```suggestion
        let firstSegment = elemAt firstPath.segments index; in
```

I had a hard time grokking this function. This should make clearer what it's about. Paths don't have levels, it's a sequence, therefore items in the sequence have an index.
