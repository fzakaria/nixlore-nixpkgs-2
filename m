From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Tue, 21 Feb 2023 07:14:02 +0000
Message-ID: <210019.rc1112638285@nixpkgs.nixlore.dev>
In-Reply-To: <210019.rc1110927773@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev> <210019.rc1110927773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#discussion_r1112638285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -258,10 +262,14 @@ in
> [...]
> -  (prevStage: stageFun prevStage {
> +  (prevStage:
> +    # previous stage0 stdenv:
> +    assert isFromBootstrapFiles prevStage.binutils.bintools;
> +    assert isFromBootstrapFiles prevStage."${localSystem.libc}";
> +    assert isFromBootstrapFiles prevStage.gcc-unwrapped;
> +    assert isFromBootstrapFiles prevStage.coreutils;
> +    assert isFromBootstrapFiles prevStage.gnugrep;

I actually wrote it this way in my first draft!  Unfortunately it is *really* hard to read:

https://github.com/NixOS/nixpkgs/commit/3d33cf83b28806ab1f4130cb1ae2e2f1b9983b01#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1e

Also you need two lists, because you have to assert that some things *are* from the bootstrap files and other things *are not* from the bootstrap files.  Or an attrset whose values are `true` or `false`, which is what I used.

There are actually four lists:

- `isFromNixpkgs`
- `isFromBootstrapFiles`
- `isBuiltByNixpkgsCompiler`
- `isBuiltByBootstrapFilesCompiler`

Now it is true that instead of:

```
isBuiltByBootstrapFilesCompiler prevStage.binutils-unwrapped
```

you could write:

```
isFromBootstrapFiles prevStage.binutils-unwrapped.stdenv.cc.cc
```

... but these lines are supposed to be both sanity-checks and also documentation, and I think the first form makes much better documentation.
