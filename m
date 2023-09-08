From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Fri, 08 Sep 2023 02:20:32 +0000
Message-ID: <214524.c1710985090@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1710985090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for looking into this! Building from the PR-branch now no longer fails in the way I described and the example works for me again.
>
> I have now found a new issue, tho: Importing `cxxlib.h` fails with:
>
> ```
> /nix/store/qwnvng0cbyx0bijm654jpmpl0516hfhx-libcxxabi-15.0.7-dev/include/cxxabi.h:20:10: fatal error: '__cxxabi_config.h' file not found
> ```
>
> For example, this `main.cpp` causes this error (using the same flake as above, just built from the PR branch).
>
> ```c
> #include<cxxabi.h>
> int main() {}
> ```
>
> I was able to work around this, by adding
>
> ```shell
> install -m 644 ../../${pname}/include/__cxxabi_config.h "$dev/include"
> ```
>
> to the end of the `postInstall` phase of `libcxxabi` locally, but I am not sure if that's the right approach here.

this change is missing from 15 https://github.com/nixos/nixpkgs/commit/6ba1b5b0b3e57a7def4e837f5599aa3ac68589a8#diff-10d812ae0081a7211c31f286a68130450af9ff7efa30fff60a337022816df01dR264
