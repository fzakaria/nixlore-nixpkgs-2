From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:48:44 +0000
Message-ID: <230387.rc1186866464@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186866464
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -16,18 +16,32 @@
> [...]
> +, monorepoSrc ? null
>  , patches ? [ ]
>  , enableManpages ? false
>  }:
>  
> +let
> +  src' =
> +    if lib.isDerivation monorepoSrc then

Could be a variety of things that can be coerced to a string in string interpolation, so this is better.

```suggestion
    if monorepoSrc != null then
```
