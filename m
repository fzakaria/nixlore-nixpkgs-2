From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meta: replace predicates with pattern over elaborated platform
Date: Fri, 27 Jan 2023 11:22:08 +0000
Message-ID: <212939.rc1088847316@nixpkgs.nixlore.dev>
In-Reply-To: <212939.patch.9c0a3417c8de@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev> <212939.patch.9c0a3417c8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939#discussion_r1088847316
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -90,4 +91,13 @@ rec {
> [...]
> +
> +  # these patterns are to be matched against the entire
> +  # {host,build,target}Platform structure; they include a `parsed={}` marker so
> +  # that `lib.meta.availableOn` can distinguish them from the patterns which
> +  # apply only to the `parsed` field.
> +
> +  platformPatterns = {
> +    isStatic = { parsed = {}; isStatic = true; };

```suggestion
  platformPatterns = mapAttrs (_: p: { parsed = {}; } // p) {
    isStatic = { isStatic = true; };
```

Maybe?
