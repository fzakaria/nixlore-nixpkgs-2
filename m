From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 03 Dec 2022 01:04:16 +0000
Message-ID: <200718.rc1038654604@nixpkgs.nixlore.dev>
In-Reply-To: <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev> <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#discussion_r1038654604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,373 @@
> [...]
> +difference { path = /foo/bar } = { commonPrefix = /foo/bar; suffix = { path = "."; }; }
> +difference { left = /foo/bar; right = /foo/baz; } = { commonPrefix = /foo; suffix = { left = "bar"; right = "baz"; }; }
> +difference { left = /foo; right = /foo/bar; } = { commonPrefix = /foo; suffix = { left = "."; right = "bar"; }; }
> +difference { left = /.; right = /foo; } = { commonPrefix = /.; suffix = { left = "."; right = "bar"; }; }
> +difference { left = /foo; right = /foo; } = { commonPrefix = /foo; suffix = { left = "."; right = "."; }; }
> +
> +# Requires at least one path
> +difference {} = <error>

This function reminds me more of the _greatest common divisor_ than _difference_.

The word _difference_ applied to paths makes me think of set difference.

**tangent**

..., which something I've considered implementing but purposefully haven't
 - https://github.com/NixOS/nixpkgs/pull/112083
 
 (noting that trees are quite different from sets of paths)

Set difference is not very different from `sources.filter` and might suggest a usage that may not perform well.
