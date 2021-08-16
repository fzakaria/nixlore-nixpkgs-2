From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add zfsPatches attribute
Date: Mon, 16 Aug 2021 17:17:14 +0000
Message-ID: <134118.rc689718121@nixpkgs.nixlore.dev>
In-Reply-To: <134118.rc689053236@nixpkgs.nixlore.dev>
References: <134118@nixpkgs.nixlore.dev> <134118.rc689053236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134118#discussion_r689718121
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -28,7 +29,7 @@ let
>  
>    common = { version
>      , sha256
> -    , extraPatches ? []
> +    , extraPatches ? zfsPatches

Thanks for the suggestion. This change is created in 2019, and I overlooked `linuxPackages.extend` exists at that time. Now I could apply my patch with your suggestion:

```
boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
  zfs = super.zfs.overrideAttrs (old: { patches = old.patches ++ [ ./foo.patch ]; })
});
```
