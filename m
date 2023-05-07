From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:31:01 +0000
Message-ID: <230387.rc1186863768@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186863768
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -97,6 +93,7 @@ stdenv.mkDerivation (rec {
>        larger LLVM Project, such as the Clang expression parser and LLVM
>        disassembler.
>      '';
> +    broken = (lib.versionOlder release_version "11" && stdenv.isDarwin && stdenv.isAarch64);

Lost this comment:

```
    # never built on aarch64-darwin since first introduction in nixpkgs
```
