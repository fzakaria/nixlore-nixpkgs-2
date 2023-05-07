From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:42:16 +0000
Message-ID: <230387.rc1186865474@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186865474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -29,15 +31,22 @@ stdenv.mkDerivation (rec {
>  
>    outputs = [ "out" "lib" "dev" ];
>  
> -  sourceRoot = if lib.versionOlder release_version "13" then null else "source/${pname}";
> +  sourceRoot =
> +    if lib.versionOlder release_version "13" then null
> +    else if ((lib.versions.major release_version) == "13") then "source/${pname}" else "${src.name}/${pname}";

`llvmPackages_13.lldb.src.name == "source"`.

```suggestion
    else "${src.name}/${pname}";
```
