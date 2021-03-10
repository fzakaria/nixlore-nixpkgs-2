From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Wed, 10 Mar 2021 06:43:58 +0000
Message-ID: <115552.rc591115800@nixpkgs.nixlore.dev>
In-Reply-To: <115552.rc590484456@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.rc590484456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r591115800
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,30 +1,27 @@
> [...]
>  
>  with lib;
>  
>  xorgserver.overrideAttrs (oldAttrs: {
>  
> -  name = "xwayland-${xorgserver.version}";
> -  buildInputs = oldAttrs.buildInputs ++ [ egl-wayland ];
> +  name = "xwayland-21.0.99.902";

Since this is still using `xorgserver.overrideAttrs` and name is set in the original `xorgserver` derivation,so we need to override it here. Question is if we really still need this and can instead turn xwayland into its own derivation.
