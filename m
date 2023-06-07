From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: only include Linux-specific dependencies when building on Linux
Date: Wed, 07 Jun 2023 22:02:36 +0000
Message-ID: <236535.rc1222219900@nixpkgs.nixlore.dev>
In-Reply-To: <236535.patch.2312d0f9f03a@nixpkgs.nixlore.dev>
References: <236535@nixpkgs.nixlore.dev> <236535.patch.2312d0f9f03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236535#discussion_r1222219900
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -79,7 +80,7 @@ in buildPythonPackage {
>      rm -rf $out/bin
>    '';
>  
> -  postFixup = ''
> +  postFixup = if stdenv.isLinux then ''

```suggestion
  postFixup = lib.optionalString stdenv.isLinux ''
```
