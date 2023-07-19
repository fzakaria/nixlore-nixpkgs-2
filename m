From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 15:29:54 +0000
Message-ID: <244358.rc1268246742@nixpkgs.nixlore.dev>
In-Reply-To: <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268246742
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -217,6 +217,45 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
> +  - `subpath`: The normalised subpath string that leads to the given path from the filesystem root, see `lib.path.subpath.normalise`
> +
> +  Laws:
> +
> +  - Appending the `root` and `subpath` gives the original path:
> +
> +        append (splitRoot p).root (splitRoot p).subpath == p

```suggestion
        p ==
          append
            (splitRoot p).root
            (splitRoot p).subpath
```

Aligning the repeated subexpression makes this more readable.
