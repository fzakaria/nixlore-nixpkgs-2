From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Sat, 10 Dec 2022 01:06:13 +0000
Message-ID: <205190.rc1044938407@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044938407
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,188 @@
> [...]
> +- Absolute paths are represented with the Nix path value type. Nix automatically normalises these paths.
> +- Subpaths are represented with the string value type. This library normalises these paths as safely as possible. In the end, subpaths are intended to be used to refer to a specific file/directory nested in an absolute base directory. Subpaths are a more strict form of relative paths, notably [without supporting `..` references](#parents).
> +
> +Notably absolute paths in a string value type are not supported, the use of the string value type for subpaths is only because the path value type doesn't support subpaths.
> +
> +This library is designed to be as safe and intuitive as possible, throwing errors when operations are attempted that would produce surprising results, and giving the expected result otherwise.
> +
> +This library is designed to work well as a dependency for the `lib.filesystem` and `lib.sources` library components. Contrary to these library components, `lib.path` is designed to not read any paths from the filesystem.

```suggestion
This library is designed to work well as a dependency for the `lib.filesystem` and `lib.sources` library components. Contrary to these library components, `lib.path` does not read any paths from the filesystem.
```
