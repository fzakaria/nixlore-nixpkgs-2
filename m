From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootiso: add missing dependencies
Date: Mon, 14 Jun 2021 13:02:02 +0000
Message-ID: <126767.rc650926258@nixpkgs.nixlore.dev>
In-Reply-To: <126767.patch.fb754bad11af@nixpkgs.nixlore.dev>
References: <126767@nixpkgs.nixlore.dev> <126767.patch.fb754bad11af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126767#discussion_r650926258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/bootiso/default.nix b/pkgs/tools/cd-dvd/bootiso/default.nix
> @@ -26,15 +33,12 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -  '';
>  
>    makeFlags = [ "prefix=${placeholder "out"}" ];
>  
>    postInstall = ''
>      wrapProgram $out/bin/bootiso \
> -      --prefix PATH : ${lib.makeBinPath [ bc jq wimlib file syslinux gnugrep busybox ]} \
> +      --prefix PATH : ${path} \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ bc jq coreutils util-linux wimlib file syslinux gnugrep busybox ]} \
```
