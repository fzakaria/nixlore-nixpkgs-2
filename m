From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 15:23:13 +0000
Message-ID: <186548.rc945305737@nixpkgs.nixlore.dev>
In-Reply-To: <186548.rc945303063@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev> <186548.rc945303063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#discussion_r945305737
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

We'll break setups where people (like me) are using this "small FHS" for having access to binaries and libraries of the plugin, but stop it from going into a headache later.
