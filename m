From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 15:35:45 +0000
Message-ID: <187887.rc951589474@nixpkgs.nixlore.dev>
In-Reply-To: <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r951589474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -87,7 +87,11 @@ edk2 = buildStdenv.mkDerivation {
>    };
>  
>    passthru = {
> -    mkDerivation = projectDscPath: attrs: buildStdenv.mkDerivation ({
> +    mkDerivation = projectDscPath: attrsOrFun: buildStdenv.mkDerivation (finalAttrs:
> +    let
> +      attrs = if lib.isFunction attrsOrFun then (attrsOrFun finalAttrs) else attrsOrFun;

```suggestion
      attrs = lib.toFunction attrsOrFun finalAttrs;
```
