From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 15:20:33 +0000
Message-ID: <186548.rc945305398@nixpkgs.nixlore.dev>
In-Reply-To: <186548.rc945303063@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev> <186548.rc945303063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#discussion_r945305398
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -6,19 +6,29 @@ symlinkJoin {
>    name = "wrapped-${obs-studio.name}";
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  paths = [ obs-studio ] ++ plugins;
> +  paths = [ obs-studio ];

> If we revert this line it puts the plugin .so and data back in the default directories which I think will re-introduce the double-load problem.

OBS will load stuff from the original `obs-studio` derivation, as that is where its real executable sits, and then load plugins from your new `symlinkJoin`s thanks to the envvars.

But, I just noted you're right in removing the `++ plugins`... The problem here is a little more fundamental, `wrapOBS` is making a small FHS when it shouldn't. If we need something more from these plugins, we should add them to `systemPackages`.
