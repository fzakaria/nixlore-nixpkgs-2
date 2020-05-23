From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: fix zha in home-assistant
Date: Sat, 23 May 2020 20:49:01 +0000
Message-ID: <88715.rc429577247@nixpkgs.nixlore.dev>
In-Reply-To: <88715.patch.0491b3c1c17d@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev> <88715.patch.0491b3c1c17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715#discussion_r429577247
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -932,7 +932,7 @@
>      "zeroconf" = ps: with ps; [ aiohttp-cors zeroconf];
>      "zerproc" = ps: with ps; [ ]; # missing inputs: pyzerproc
>      "zestimate" = ps: with ps; [ xmltodict];
> -    "zha" = ps: with ps; [ pyserial zha-quirks zigpy-deconz]; # missing inputs: bellows zigpy-cc zigpy-xbee zigpy-zigate zigpy
> +    "zha" = ps: with ps; [ bellows pyserial zha-quirks zigpy zigpy-cc zigpy-deconz zigpy-xbee zigpy-zigate];

Note of interest which I don't know what to do about:

When I ran the generator to update this file it did put the `zigpy` dependency at the end of the list. Then home-assistant failed to load `zigpy.config` because something seemed to depend on it before it was loaded. This may be an upstream issue in how the requirements list is parsed, otherwise it's a sorting issue in our updater file.

cc @FRidh
