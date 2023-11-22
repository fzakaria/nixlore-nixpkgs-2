From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Wed, 22 Nov 2023 18:14:59 +0000
Message-ID: <158079.rc1402503385@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc1402464566@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc1402464566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r1402503385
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

Your design looks like it resolves my concern over hardware.drivers.packages making mesa hard to override.

What's the benefit of splitting up enabling opengl and vulkan? Bundling everything in mesa together is somewhat expected so the default shouldn't be to split that up or it will add a new confusing way to have games break.

Similarly, mesa should probably default to on if any graphics drivers are in use to match current behavior and behavior of other distros.  
Enabling only nvidia libs should be possible but it's unusual and wouldn't be a good thing to have happen by default or accident.
