From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta still fails to build (again, again) on kernel 5.18
Date: Thu, 11 Aug 2022 18:16:33 +0000
Message-ID: <177798.c1212334476@nixpkgs.nixlore.dev>
In-Reply-To: <177798@nixpkgs.nixlore.dev>
References: <177798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177798#issuecomment-1212334476
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   boot.kernelModules = [ "wl" ];
>   boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
> }
> ```
> 
> This is the only thing I have for wifi and it builds correctly with `boot.kernelPackages = pkgs.linuxPackages_latest;` I'm sorry but I still can't reproduce the issue that you guys are experiencing.

that too works reagardless of `kernelPackages`

but still can't scan 

here are the links to 

* flakes directory : https://codeberg.org/XADE/dotbin/src/branch/main/.config/osnix

* hardware profile : https://codeberg.org/XADE/dotbin/src/branch/main/.config/osnix/rig/dell/inspiron/3442/default.nix

----

UPDATE: 

**network manager** is working with **wpa supplicant** as backend.
Weirdly, On **replacing wpa supplicant** with **iwd** the wireless card isn't even detected.
