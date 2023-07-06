From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: make sure all kernel modules are loaded before creating swap devices.
Date: Thu, 06 Jul 2023 21:18:04 +0000
Message-ID: <239163.rc1254928858@nixpkgs.nixlore.dev>
In-Reply-To: <239163.patch.b20823ca2132@nixpkgs.nixlore.dev>
References: <239163@nixpkgs.nixlore.dev> <239163.patch.b20823ca2132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239163#discussion_r1254928858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -252,6 +252,7 @@ in
>            let realDevice' = escapeSystemdPath sw.realDevice;
>            in nameValuePair "mkswap-${sw.deviceName}"
>            { description = "Initialisation of swap device ${sw.device}";
> +            after = [ "systemd-modules-load.service" ];

Please add a short comment based on your description here so that people in the future easily know why we have this.
