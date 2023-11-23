From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Thu, 23 Nov 2023 09:19:29 +0000
Message-ID: <158079.rc1403107807@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc1402464566@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc1402464566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r1403107807
X-GitHub-Login: LunNova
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

> A regular desktop user does not require Vulkan drivers

I think this will change soon - wayland compositors are in various stages (eg kwin https://invent.kde.org/plasma/kwin/-/issues/169 ) of investigating or supporting vulkan and I would be surprised if this doesn't eventually become the default.

As long as the defaults are good / the behavior for someone who installs NixOS and wants to have their graphics card work as expected is good then I support your proposal for making very granular options available.
