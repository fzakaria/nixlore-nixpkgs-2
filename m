From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Thu, 20 Jan 2022 20:51:35 +0000
Message-ID: <155522.rc789140961@nixpkgs.nixlore.dev>
In-Reply-To: <155522.patch.1394bfc32a7f@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev> <155522.patch.1394bfc32a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#discussion_r789140961
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -300,6 +300,19 @@ rec {
> [...]
> +    # Allow a newline character at the end and trim it in the merge function.
> +    singleLineStr =
> +      let
> +        inherit (strMatching "[^\n\r]*\n?") check merge;
> +      in
> +      mkOptionType {
> +        name = "singleLineStr";
> +        description = "string that doesn't contain [\\n\\r]";

this isn't quite correct anymore and could be misleading, but not sure how to phrase it well without introducing odd artifacts in composite types (eg how `listOf` uses a `list of ${elem}s` as its description)

maybe something like this?
```suggestion
        description = "(optionally [\\r\\n]-terminated) single-line string";
```
