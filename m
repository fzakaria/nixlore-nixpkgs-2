From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxload: changed $out/sbin to $out/bin
Date: Thu, 19 Jan 2023 23:42:01 +0000
Message-ID: <211624.rc1081979485@nixpkgs.nixlore.dev>
In-Reply-To: <211624.patch.1a6ed8a33969@nixpkgs.nixlore.dev>
References: <211624@nixpkgs.nixlore.dev> <211624.patch.1a6ed8a33969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211624#discussion_r1081979485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
>  
>    # fxload binary exist inside the `examples/bin` directory of `libusb1`
>    postFixup = ''
> -    mkdir -p $out/sbin
> +    mkdir -p $out/bin
> +    ln -s $out/sbin $out/bin

```suggestion
    mv $out/sbin $out/bin
```
