From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: use zstd
Date: Sun, 27 Dec 2020 15:13:43 +0000
Message-ID: <107703.rc549124580@nixpkgs.nixlore.dev>
In-Reply-To: <107703.patch.a6b5693a71fa@nixpkgs.nixlore.dev>
References: <107703@nixpkgs.nixlore.dev> <107703.patch.a6b5693a71fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107703#discussion_r549124580
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -513,7 +513,13 @@ in
>      };
>  
>      boot.initrd.compressor = mkOption {
> -      default = "gzip";
> +      default = (
> +        if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.9" then
> +          "${lib.getBin pkgs.zstd}/bin/zstd -10"

The right way to do this after #97145 is just
```nix
{ 
  default = if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.9" then "zstd" else "gzip";
}
```
