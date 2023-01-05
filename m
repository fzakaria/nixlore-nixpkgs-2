From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:41:19 +0000
Message-ID: <209063.rc1062985897@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062977802@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062977802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062985897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        patchelf perl texinfo xz;
> +
> +      ${localSystem.libc} = getLibc prevStage;
> +
> +      gcc-unwrapped =
> +        let makeStaticLibrariesAndMark = pkg:
> +              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
> +                .overrideAttrs (a: { pname = "${a.pname}-stage2"; });

> List of packages with more than one build after the change:

```
$ nix-store --query ... | uniq -c | ...
```

Using `uniq -c` here is misleading.  The fact that the lists in the first comment of this PR are roughly the same length is misleading; it's the *numbers* in the first column that matter.  Try `uniq -D` instead:

```
nix-store -q --requisites $(nix-instantiate . -A stdenv) \
| cut -b45- \
| sort \
| grep '\.drv$' \
| uniq -D
```

It also matters a lot *which* packages are rebuilt.  The `bootstrap-stageX-stdenv-linux.drv` derivations are just `linkFarm`s; they are basically instantaneous.  But `gettext` takes forever (very poor internal build parallelism) and is a serialization point in the build graph.

Based on a diff of the output of the command above before and after, it looks like we've added:

- **two** more rebuilds of `gcc` (only *one* expected -- update the PR title?)
- one more rebuild of `binutils`
- one more rebuild of `gettext` :vomiting_face: 
- **two** more rebuilds of `gmp-with-cxx`
- **two** more rebuilds of `mpfr`
- one more build of `libxcrypt`
- one more build of `zlib`
- **two** more rebuilds of `which`
