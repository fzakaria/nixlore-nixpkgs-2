From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Fri, 21 Jul 2023 10:05:14 +0000
Message-ID: <242695.rc1270500431@nixpkgs.nixlore.dev>
In-Reply-To: <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1270500431
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,37 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  Laws:
> +
> +  - Splitting a subpath into components and [joining](#function-library-lib.path.subpath.join) the components gives the same subpath but [normalised](#function-library-lib.path.subpath.normalise):
> +
> +        subpath.join (subpath.components s) == subpath.normalise s
> +
> +  Type:
> +    subpath.components :: String -> [ String ]

```suggestion
    subpath.components :: String -> List String
```

I wish we didn't repeat Haskell's mistake. At your discretion.
