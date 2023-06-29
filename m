From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.26.0 -> 0.28.0
Date: Thu, 29 Jun 2023 11:50:18 +0000
Message-ID: <240520.rc1246513534@nixpkgs.nixlore.dev>
In-Reply-To: <240520.patch.55803d0b2716@nixpkgs.nixlore.dev>
References: <240520@nixpkgs.nixlore.dev> <240520.patch.55803d0b2716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240520#discussion_r1246513534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -31,8 +31,11 @@ python.pkgs.buildPythonApplication rec {
> [...]
>    ];
>  
> -  propagatedBuildInputs = [ python.pkgs.netaddr ];
> -  nativeBuildInputs = [ makeWrapper cmake flex bison llvmPackages.llvm.dev ];
> +  propagatedBuildInputs = [ python3.pkgs.netaddr ];
> +  nativeBuildInputs = [
> +    makeWrapper cmake flex bison llvmPackages.llvm.dev zip
> +    python3.pkgs.setuptools

```suggestion
    bison
    cmake
    flex
    llvmPackages.llvm.dev
    makeWrapper
    python3.pkgs.setuptools
    zip
```
