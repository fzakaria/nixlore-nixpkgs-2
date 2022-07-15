From: "hcur" <hcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 23:18:22 +0000
Message-ID: <181300.rc922572743@nixpkgs.nixlore.dev>
In-Reply-To: <181300.rc922537760@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.rc922537760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r922572743
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libXi
> +, libXinerama
> +, libXft
> +, libXfixes
> +, libXtst
> +, libX11
> +, libXext
> +, waylandSupport ? false, cairo, libxkbcommon, wayland

I figure, my reasoning being here:

https://github.com/rvaiya/warpd/blob/master/src/platform/wayland/wayland.h#L22

The project's README states xkbcommon as a dependency (for an ubuntu build), and libxkbcommon seemed to, based on a best guess, fill that hole.
