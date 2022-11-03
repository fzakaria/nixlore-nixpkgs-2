From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/stdenv/cross-compilation.chapter.md: explain tuples
Date: Thu, 03 Nov 2022 23:36:53 +0000
Message-ID: <180030.rc1013488054@nixpkgs.nixlore.dev>
In-Reply-To: <180030.patch.d1100977673b@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev> <180030.patch.d1100977673b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030#discussion_r1013488054
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -44,7 +44,11 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
>  
>  `config`
>  
> -: This is a 3- or 4- component shorthand for the platform. Examples of this would be `x86_64-unknown-linux-gnu` and `aarch64-apple-darwin14`. This is a standard format called the "LLVM target triple", as they are pioneered by LLVM. In the 4-part form, this corresponds to `[cpu]-[vendor]-[os]-[abi]`. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed. This needs a better name than `config`!
> +: This is a 3-, 4-, or 5- component shorthand for the platform.  Examples of this would be `x86_64-unknown-linux-gnux32`, `aarch64-apple-darwin14`, and `mips64el-unknown-linux-muslabin32`.  This is a standard format [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type) and [adopted by LLVM](https://clang.llvm.org/docs/CrossCompilation.html#target-triple).
> +
> +In the 5-part form, this corresponds to `[cpu]-[vendor]-[os]-[libc][abi]`; note that there is no hyphen separating the `[libc]` field from the `[abi]` field. This format is strictly more informative than the "Nix system double", the format used by the nix interpreter.  This needs a better name than `config`!

```suggestion
: This is a 3-, 4-, or 5-component shorthand for the platform.
 
  Format:
  
  - `[cpu]-[vendor]-[os]`
  - `[cpu]-[vendor]-[os]-[abi]`
  - `[cpu]-[vendor]-[os]-[libc][abi]`

  :::{.note}
  There is no hyphen separating the `[libc]` field from the `[abi]` field.
  :::  

  Examples:
  
  - `aarch64-apple-darwin14`
  - `x86_64-unknown-linux-gnux32`
  - `mips64el-unknown-linux-muslabin32`
  
  This is a standard format [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type) and [adopted by LLVM](https://clang.llvm.org/docs/CrossCompilation.html#target-triple).
  It is strictly more informative than the platform string `[cpu]-[os]` used by Nix.
  <!-- TODO: link to a specification of the platform string used by Nix in the Nix manual, once such a thing exists -->
```
