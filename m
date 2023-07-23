From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Sun, 23 Jul 2023 07:50:41 +0000
Message-ID: <236041.rc1271400363@nixpkgs.nixlore.dev>
In-Reply-To: <236041.rc1270681050@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.rc1270681050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1271400363
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35813,22 +35813,20 @@ with pkgs;
> [...]
> +  };
>    wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };
>  
> +  wayfirePlugins = recurseIntoAttrs (
> +    callPackage ../applications/window-managers/wayfire/plugins.nix { }
> +  );
> +  wayfire-with-plugins = callPackage ../applications/window-managers/wayfire/wrapper.nix {
> +    plugins = with wayfirePlugins; [ wcm wf-shell ];

wf-shell provides components such as wayland-logout/wf-background/wf-dock/wf-panel

wcm is a gui configuration manager

These 2 packages can make wayfire out of the box, it is recommended to install by default
