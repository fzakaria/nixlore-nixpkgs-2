From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 10:18:37 +0000
Message-ID: <209099.rc1069193213@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069193213
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      (all (path: subpathInvalidReason path == null) paths)
> +      # Otherwise we take our time to gather more info for a better error message
> +      (let
> +        # Strictly go through each path, throwing on the first invalid one
> +        # Tracks the list index in the fold accumulator
> +        trigger = foldl' (i: path:
> +          if subpathInvalidReason path != null
> +          then throw "lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string: ${subpathInvalidReason path}"

```suggestion
          then throw ''
            lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string:
              ${subpathInvalidReason path}
          ''
```

Since those strings are fairly long, I think we should break them down to roughly fit into a standard terminal.
No strong opinion on indentation, but it *may* help with debugging by indicating level of detail.

I did not follow that idea on the `path.normalise` PR, but it of course applies to that code, too.
