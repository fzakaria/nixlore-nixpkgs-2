From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:40:16 +0000
Message-ID: <205190.rc1046416800@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046416800
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +        elemAt parts ((skipStart + index) * 2)
> +      ) componentCount;
> +
> +  # joins subpath components together
> +  joinSubpath = components:
> +    # Always return relative paths with `./` as a prefix (./path.md#leading-dots-for-subpaths)
> +    "./" +
> +    # An empty string is not a valid subpath, so we need to return a `.` when we have no components

```suggestion
  # joins relative path components together
  join = components:
    # Always return relative paths with `./` as a prefix (./path.md#leading-dots-for-subpaths)
    "./" +
    # An empty string is not a valid relative path, so we need to return a `.` when we have no components
```

Nothing specific to subpaths here.
