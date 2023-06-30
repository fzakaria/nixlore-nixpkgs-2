From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: make sure all kernel modules are loaded before creating swap devices.
Date: Fri, 30 Jun 2023 14:24:03 +0000
Message-ID: <239163.rc1247928546@nixpkgs.nixlore.dev>
In-Reply-To: <239163.rc1241457204@nixpkgs.nixlore.dev>
References: <239163@nixpkgs.nixlore.dev> <239163.rc1241457204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239163#discussion_r1247928546
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -252,6 +252,8 @@ in
>            let realDevice' = escapeSystemdPath sw.realDevice;
>            in nameValuePair "mkswap-${sw.deviceName}"
>            { description = "Initialisation of swap device ${sw.device}";
> +            requires = [ "systemd-modules-load.service" ];

Thanks! I changed it as suggested.
