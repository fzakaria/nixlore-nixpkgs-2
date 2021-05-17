From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 17:06:43 +0000
Message-ID: <123381.rc633707923@nixpkgs.nixlore.dev>
In-Reply-To: <123381.rc633698762@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev> <123381.rc633698762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#discussion_r633707923
X-GitHub-Login: primeos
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

Yes, that should work. We're already using it for the Sway module but tbh I'd prefer to keep that part out of this PR (due to the re-testing overhead, etc.).
**Edit:** I did later consider to add this but it didn't really fit into the existing two commits and thee commits in this PR felt a bit "much".
