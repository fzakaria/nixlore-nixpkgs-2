From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Octave packages fail to build ever since 7.1.0
Date: Wed, 11 May 2022 21:12:33 +0000
Message-ID: <168943.c1124300055@nixpkgs.nixlore.dev>
In-Reply-To: <168943@nixpkgs.nixlore.dev>
References: <168943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168943#issuecomment-1124300055
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So digging into it, this is an issue raised by Octave's package management system itself. Namely, this `if`-statement from `octave-7.1.0/scripts/pkg/private/build.m`
```octave
## If there is no configure or Makefile within src/, there is nothing
## to do to prepare a "binary" package.  We only repackage to add more
## info to the tarball filename (version and arch).
if (! exist (fullfile (build_root, "src", "configure"), "file")
    && ! exist (fullfile (build_root, "src", "Makefile"), "file"))
  arch_abi = "any-none";
else
  arch_abi = getarch ();
  configure_make (desc, build_root, verbose);
  unlink (fullfile (build_root, "src", "configure"));
  unlink (fullfile (build_root, "src", "Makefile"));
endif
```
Line 80 in that file is the `unlink (fullfile (build_root, "src", "configure"));` statement. It expects to remove a `$build_root/src/configure` file, which is not existing. 

> A list of some packages that didn't break:
>
>    `octave.pkgs.netcdf`
>    `octave.pkgs.symbolic`
>    `octave.pkgs.control`
>
>Could be this is an upstream issue.

The reason the other packages did _not_ break was because they either do not have a `src` directory (`symbolic`) or they actually _do_ have a generated `configure` file (netcdf & control).

You can technically solve this by adding an empty `configure` script to the `src` directory. I manually did this, and the `io` package built correctly again.
As for _why_ this change happened, I cannot tell. The particular `if` statement shown did not change between 6.4.0 and 7.1.0 in the `build.m` file.
