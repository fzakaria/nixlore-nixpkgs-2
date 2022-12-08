From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 21:51:45 +0000
Message-ID: <205190.rc1043858919@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1210819282@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1210819282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1043858919
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +
> +
> +### Parents
> +[parents]: #parents
> +
> +Context: Relative paths can have `..` components, which refer to the parent directory
> +
> +Decision: `..` path components in relative paths are not supported, nor as inputs nor as outputs.

So our stringly path type *isn't* a relative path type. Rather, it is a subpath.

Of course subpaths _are_ relative paths, but not the other way around. However, the goal is to have a single characterization (type), and the single type is used in both positive and negative positions, so the subtyping relation is irrelevant. (In other words, you can get away with calling the return value a relative path, but you can't get away with calling the parameter type a relative path)

```suggestion
Decision: `..` path components in string paths are not supported, neither as inputs nor as outputs. Hence, string paths are called subpaths, rather than relative paths.
```
