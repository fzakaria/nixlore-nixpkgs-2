From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 21 Jul 2023 13:31:37 +0000
Message-ID: <236041.rc1270681050@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.bf9d4a19bbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1270681050
X-GitHub-Login: AndersonTorres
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

What is/should be the default at all?
