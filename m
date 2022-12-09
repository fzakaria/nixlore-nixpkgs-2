From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 09:27:43 +0000
Message-ID: <205190.rc1044251458@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043865353@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043865353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044251458
X-GitHub-Login: fricklerhandwerk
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

@roberth I suppose you meant this?

```suggestion
- :heavy_plus_sign: If we wanted relative paths to behave according to the "physical" interpretation, it would require resolving symlinks, since e.g. `foo/..` would not be the same as `.` if `foo` is a symlink.
  - :heavy_minus_sign: The "logical" interpretation is also valid, and is used by some software. It is simpler, and not using symlinks at all is safer.
  - :heavy_plus_sign: Mixing both models can lead to surprises.
```

We could make clear the "physical" and "logical" interpretations in the terminology section. Where by "physical" we mean the directory tree and the relations between nodes, and by "logical" we mean paths as a sequence of names.
