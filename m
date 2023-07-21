From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Fri, 21 Jul 2023 09:54:55 +0000
Message-ID: <244358.rc1270490454@nixpkgs.nixlore.dev>
In-Reply-To: <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1270490454
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,8 +271,57 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      root = deconstructed.root;
> +      subpath = joinRelPath deconstructed.components;
> +    };
> +
>    /* Whether a value is a valid subpath string.
> 
> +  A subpath string points to a specific file or directory within an absolute base directory.
> +  It is a stricter form of a relative path, notably without support for `..` components, since those could escape the base directory.

```suggestion
  It is a stricter form of a relative path that excludes `..` components, since those could escape the base directory.
```

I also thought "disallows `..`", but that would be too strong. They're strings so, we can't claim to be super strict about it. That could set the wrong expectation for programs that aren't `lib`.
