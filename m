From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Sun, 23 Jul 2023 14:42:22 +0000
Message-ID: <236041.rc1271462586@nixpkgs.nixlore.dev>
In-Reply-To: <236041.rc1270681050@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.rc1270681050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1271462586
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

Then this should be replicated on the NixOS module.
Although Nixpkgs includes NixOS in a monorepo fashion, NixOS should not assume the defaults of Nixpkgs, otherwise the whole purpose of default settings is defeated.
