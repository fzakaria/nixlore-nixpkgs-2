From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I2p: 2.1.0 -> 2.2.0
Date: Tue, 11 Apr 2023 21:52:36 +0000
Message-ID: <224443.rc1163368000@nixpkgs.nixlore.dev>
In-Reply-To: <224443.patch.729be44d98ef@nixpkgs.nixlore.dev>
References: <224443@nixpkgs.nixlore.dev> <224443.patch.729be44d98ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224443#discussion_r1163368000
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -13,11 +13,15 @@
> [...]
>    pname = "i2p";
> -  version = "2.1.0";
> +  version = "2.2.0";
>  
>    src = fetchurl {
> -    url = "https://files.i2p-projekt.de/${version}/i2psource_${version}.tar.bz2";
> -    sha256 = "sha256-gwmMEncgTFVpKEsys37xN2VrJ7/hXvkD7KLafCaSiNE=";
> +    urls = map (x: "${x}/${version}/i2psource_${version}.tar.bz2") [

```suggestion
    urls = map (mirror: "${mirror}/${finalAttrs.version}/i2psource_${finalAttrs.version}.tar.bz2") [
```
