From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 16:52:43 +0000
Message-ID: <123381.rc633698762@nixpkgs.nixlore.dev>
In-Reply-To: <123381.patch.f691e6c074da@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev> <123381.patch.f691e6c074da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#discussion_r633698762
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -17,56 +17,27 @@ in
> [...]
> -    #   [backend/drm/util.c:215] Unable to add DRM framebuffer: No such file or directory
> -    #   [backend/drm/legacy.c:15] Virtual-1: Failed to set CRTC: No such file or directory
> -    #   [backend/drm/drm.c:618] Failed to initialize renderer on connector 'Virtual-1': initial page-flip failed
> -    #   [backend/drm/drm.c:701] Failed to initialize renderer for plane
> -    boot.kernelPackages = pkgs.linuxPackages_latest;
> +    hardware.opengl.enable = true;
> +    programs.xwayland.enable = true;
> +    environment.systemPackages = [ pkgs.cagebreak pkgs.wallutils ];

I wonder whether we could change wallutils for the wayland protocol info cli tool of emersion (I believe)
