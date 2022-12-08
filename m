From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 21:42:04 +0000
Message-ID: <205190.rc1043852433@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1210819282@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1210819282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1043852433
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,152 @@
> [...]
> +
> +This library is designed to be as safe and intuitive as possible, throwing errors when operations are attempted that would produce surprising results, and giving the expected result otherwise.
> +
> +This library is designed to work well as a dependency for the `lib.filesystem` and `lib.sources` library components. Contrary to these library components, `lib.path` is designed to not read any paths from the filesystem.
> +
> +This library makes only these assumptions about paths and no others:
> +- `dirOf path` returns the path to the parent directory of `path`, unless `path` is the filesystem root, in which case `path` is returned
> +  - There can be multiple filesystem roots: `p == dirOf p` and `q == dirOf p` does not imply `p == q`

I think this is a typo. I hope transitivity of `==` still holds :)

```suggestion
  - There can be multiple filesystem roots: `p == dirOf p` and `q == dirOf q` does not imply `p == q`
```
