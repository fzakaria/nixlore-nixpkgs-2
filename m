From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 22:01:34 +0000
Message-ID: <205190.rc1043865353@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1210819282@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1210819282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1043865353
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Context: Relative paths can have `..` components, which refer to the parent directory
> +
> +Decision: `..` path components in relative paths are not supported, nor as inputs nor as outputs.
> +
> +
> +Arguments
> +
> +- :heavy_plus_sign: It requires resolving symlinks to have proper behavior, since e.g. `foo/..` would not be the same as `.` if `foo` is a symlink.

```suggestion
- :heavy_plus_sign: If we'd want symlinks to behave according to the "physical" interpretation, it requires resolving symlinks, since e.g. `foo/..` would not be the same as `.` if `foo` is a symlink.
  - :heavy_plus_sign: The "logical" interpretation is also valid, and is used by some software. It is simpler and therefore perhaps more secure.
  - :heavy_plus_sign: Mixing both models can lead to surprises.
```
