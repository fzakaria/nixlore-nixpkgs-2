From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 10:20:38 +0000
Message-ID: <209063.rc1063986563@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063986563
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

> This PR makes it more difficult to fix the problem the right way later on.

Why do you think it will make things more difficult to fix?

You can just remove one extra stage (and maybe shuffle around a few thing you don't want to rebuild) and add your steps. In fact if you were to change `gcc` outputs you could just throw all the stages out and add new ones. It's trivial if you know you want to achieve.

I'll cite the things to roll back here in full:

```nix 
  # 2nd stdenv that contains our own rebuilt binutils and is used for
  # compiling our own gcc.
  #
  # resulting stage2 stdenv:
  # - coreutils, glibc: from bootstrapFiles
  # - binutils, gcc: from nixpkgs, built by bootstrapFiles toolchain
  (prevStage: stageFun prevStage {
    name = "bootstrap-stage2";

    overrides = self: super: {
      inherit (prevStage)
        ccWrapperStdenv
        bash bison gnum4 coreutils gnugrep
        patchelf perl texinfo xz;

      ${localSystem.libc} = getLibc prevStage;

      gcc-unwrapped =
        let makeStaticLibrariesAndMark = pkg:
              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
                .overrideAttrs (a: { pname = "${a.pname}-stage2"; });
        in super.gcc-unwrapped.override {
        # Link GCC statically against GMP etc.  This makes sense because
        # these builds of the libraries are only used by GCC, so it
        # reduces the size of the stdenv closure.
        gmp = makeStaticLibrariesAndMark super.gmp;
        mpfr = makeStaticLibrariesAndMark super.mpfr;
        libmpc = makeStaticLibrariesAndMark super.libmpc;
        isl = makeStaticLibrariesAndMark super.isl_0_20;
        # Use a deterministically built compiler
        # see https://github.com/NixOS/nixpkgs/issues/108475 for context
        reproducibleBuild = true;
        profiledCompiler = false;
      };
    };

    # `libtool` comes with obsolete config.sub/config.guess that don't recognize Risc-V.
    extraNativeBuildInputs =
      lib.optional (localSystem.isRiscV) prevStage.updateAutotoolsGnuConfigScriptsHook;
  })
```

39 lines of well isolated change.

The other changes do not need to be rolled back and are quality-of-life improvements. They are prerequisites for this change to work though.

> If this was the reason for such a rush, we could simply https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362225258 instead.

Every time new person encountered `libgcc_s.so.1` mismatch it was proposed to update `bootstrapTools`. It never happened. I remember it ongoing for at least 6 months. Looking at `gcc` versions I think we are broken for a year.

> Is there an issue or link for this?

There are many issues:

- One of the more comprehensive ones is linked under this PR: https://github.com/NixOS/nixpkgs/issues/208412
- Another is that `nixpkgs` `glibc` is built using `bootstrapTools`'s `gcc`. If we don't upgrade `gcc` on a regular basis for all targets (and we don't, and I don't see us doing it) it's a very annoying property to keep in mind.

> Rebuilding the aarch64 bootstrap-files is an easy-to-revert change. This PR is not.

Mechanically they are equally easy to revert. Breakage-wise they are both hard to revert as dependencies rely on environment correctness.
