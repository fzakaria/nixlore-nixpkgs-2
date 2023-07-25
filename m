From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:31:45 +0000
Message-ID: <244706.rc1272904144@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272904144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -92,6 +106,41 @@ let
> [...]
> +    then "Image.xz"
> +  else if stdenv.hostPlatform.isSparc64
> +    then "Image.gz"
> +  else if stdenv.hostPlatform.isSparc
> +    then "vmlinux"
> +  else if stdenv.hostPlatform.isS390
> +    then "bzImage"
> +  else if stdenv.hostplatform.isLoongArch64

```suggestion
  else if stdenv.hostPlatform.isLoongArch64
```
