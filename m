From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Wed, 13 Oct 2021 22:35:27 +0000
Message-ID: <141583.rc728495008@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r728495008
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    substituteInPlace src/preload.conf.in --replace "default_memcached" "${memcached}"
> +    substituteInPlace src/preload.conf.in --replace "default_doscan" "${doscan}"
> +    substituteInPlace src/preload.conf.in --replace "default_dopredict" "${dopredict}"
> +    substituteInPlace src/preload.conf.in --replace "default_autosave" "${autosave}"
> +    substituteInPlace src/preload.conf.in --replace "/usr/;/lib;/var/cache/;!/" "${mapprefix}"
> +    substituteInPlace src/preload.conf.in --replace "!/usr/sbin/;!/usr/local/sbin/;/usr/;!/" "${exeprefix}"
> +    substituteInPlace src/preload.conf.in --replace "default_maxprocs" "${processes}"
> +    substituteInPlace src/preload.conf.in --replace "default_sortstrategy" "${sortstrategy}"

```nix
    substituteInPlace src/preload.conf.in \
      --replace "default_cycle" "${cycle}" \
      --replace "default_usecorrelation" "${usecorrelation}"
```
do this for all 


but instead of this you should make a module and use [rfc42 style options](https://github.com/NixOS/rfcs/pull/42)

examples : https://github.com/NixOS/nixpkgs/pull/140096/files https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/gamemode.nix
