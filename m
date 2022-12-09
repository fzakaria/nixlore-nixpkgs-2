From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 23:16:17 +0000
Message-ID: <205190.rc1044906316@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044906316
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +      ) componentCount;
> +
> +  # joins subpath components together
> +  joinSubpath = components:
> +    "./" +
> +    # An empty string is not a valid subpath, so we need to return a `.` when we have no components
> +    (if components == [] then "."
> +    else concatStringsSep "/" components);

I think that one is self-evident. The only thing we should remind of are the design decisions, as one could read the code without having seen the design document.

```suggestion
   # Always return relative paths with `./` as a prefix (./path.md#leading-dots-for-subpaths)
    "./" + (if components == [] then "." else concatStringsSep "/" components);
```

At least by the time you get here by reading this code back to back, you're into its story so much that there is little left to explain.
