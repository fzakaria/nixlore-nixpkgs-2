From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix clangd wrapper
Date: Fri, 23 Apr 2021 04:50:04 +0000
Message-ID: <120229.rc618935577@nixpkgs.nixlore.dev>
In-Reply-To: <120229.patch.782cb7aea0e6@nixpkgs.nixlore.dev>
References: <120229@nixpkgs.nixlore.dev> <120229.patch.782cb7aea0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120229#discussion_r618935577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
> @@ -9,14 +9,14 @@ in stdenv.mkDerivation {
>  
>    dontUnpack = true;
>  
> +  cc = llvmPackages.stdenv.cc;

Would this not be more logical?

```suggestion
  inherit (stdenv) cc;
```
