From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Wed, 02 Sep 2020 11:30:04 +0000
Message-ID: <96697.rc481998232@nixpkgs.nixlore.dev>
In-Reply-To: <96697.rc481766947@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.rc481766947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r481998232
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xwayland.nix b/nixos/modules/services/x11/xwayland.nix
> @@ -0,0 +1,43 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.xwayland;

Well, it depends on which definition of service we use:
- `Xwayland` could be run at boot time by the display manager
- `Xwayland` is running in the background, translating requests from X protocol to Wayland protocol (and vice-versa)
- `Xwayland` is actually `xorg-server` (which is considered as a service) compiled with specific configure options 

I've moved it to `programs`, however if you agree with the reasons I provided, I could move it back
