From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: fix the service path to multipathd
Date: Thu, 11 Mar 2021 22:37:44 +0000
Message-ID: <115960.rc592772019@nixpkgs.nixlore.dev>
In-Reply-To: <115960.patch.94a291a5b768@nixpkgs.nixlore.dev>
References: <115960@nixpkgs.nixlore.dev> <115960.patch.94a291a5b768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115960#discussion_r592772019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
> @@ -16,7 +16,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -    substituteInPlace libmultipath/Makefile --replace /usr/include/libdevmapper.h ${lib.getDev lvm2}/include/libdevmapper.h
> +    substituteInPlace libmultipath/Makefile \
> +      --replace /usr/include/libdevmapper.h ${lib.getDev lvm2}/include/libdevmapper.h
> +
> +    substituteInPlace multipathd/multipathd.service \
> +      --replace /sbin/modprobe ${lib.getBin kmod}/sbin/modprobe \

```suggestion
      --replace /sbin/modprobe ${lib.getBin kmod}/bin/modprobe \
```
NixOS has no sbin.

``/nix/store/5mrjf49b5ys5gmigxiwar40qdp8wixk8-kmod-27/bin/modprobe``
