From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Thu, 23 Nov 2023 09:05:29 +0000
Message-ID: <158079.rc1403092154@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc1402464566@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc1402464566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r1403092154
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -155,6 +155,9 @@ in
>          "Use services.xserver.fontPath instead of useXFS")
>        (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
>          "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
> +      (mkRemovedOptionModule ["services" "xserver" "videoDriver" ]
> +        "Use hardware.gpu.drivers instead")
> +      (mkRenamedOptionModule [ "services" "xserver" "videoDrivers" ] [ "hardware" "gpu" "drivers" ])

> What's the benefit of splitting up enabling opengl and vulkan?

The reasoning is that these can be en-/disabled separately is that these are entirely separate acceleration APIs. A regular desktop user does not require Vulkan drivers, oneAPI or CUDA.

It also simplifies enabling less usual APIs as all you'd need to do is set `hardware.acceleration.obscureAPI.enable = true` and if there is a "mesa situation" where its the most sensible driver to use, we might opt to enable that driver when the API gets enabled.

> mesa should probably default to on if any graphics drivers are in use to match current behavior and behavior of other distros.

This is what I meant with enabling mesa when the desktop is enabled.
