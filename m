From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:29:45 +0000
Message-ID: <209099.rc1068733031@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068733031
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +        trigger = foldl' (i: path:
> +          if subpathInvalidReason path != null
> +          then throw "lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string: ${subpathInvalidReason path}"
> +          else i + 1
> +        ) 0 paths;
> +
> +        # The trigger should never evaluate, but if it does for some reason
> +        # we'll still throw a good error. abort so it's not `tryEval`-catchable

```suggestion
        # This should never evaluate; throw a useful error just in case.
        # Use `abort` so it cannot be caught by `tryEval`.
```
