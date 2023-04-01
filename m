From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 12:28:36 +0000
Message-ID: <223939.rc1155104917@nixpkgs.nixlore.dev>
In-Reply-To: <223939.rc1155101897@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev> <223939.rc1155101897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#discussion_r1155104917
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -26,6 +26,8 @@ let
>    nvidiaPersistencedEnabled =  cfg.nvidiaPersistenced;
>    nvidiaSettings = cfg.nvidiaSettings;
>    busIDType = types.strMatching "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?";
> +
> +  ibtSupport = cfg.open || (nvidia.overrideIbtSupport or (lib.versionAtLeast nvidia_x11.version "530"));

New revision should behave like this:
* if driver has `ibtSupport` set use that, otherwise derive from driver version.
* If the driver doesn't have an `ibtSupport` attribute, default to off for safety.
