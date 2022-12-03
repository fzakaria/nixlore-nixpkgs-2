From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 03 Dec 2022 01:08:33 +0000
Message-ID: <200718.rc1038655398@nixpkgs.nixlore.dev>
In-Reply-To: <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev> <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#discussion_r1038655398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,373 @@
> [...]
> +
> +Take the difference between multiple paths, returning the common prefix between them and the respective suffices.
> +
> +Examples:
> +```nix
> +difference { path = /foo/bar } = { commonPrefix = /foo/bar; suffix = { path = "."; }; }
> +difference { left = /foo/bar; right = /foo/baz; } = { commonPrefix = /foo; suffix = { left = "bar"; right = "baz"; }; }
> +difference { left = /foo; right = /foo/bar; } = { commonPrefix = /foo; suffix = { left = "."; right = "bar"; }; }

```suggestion
difference { a = /foo; b = /foo/bar; c = /foo/baz } = { commonPrefix = /foo; suffix = { a = "."; b = "bar"; c = "baz"; }; }
```

Illustrate that the names are up to the caller, for those who don't normally read types.
