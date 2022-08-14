From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 15:32:03 +0000
Message-ID: <186548.rc945306881@nixpkgs.nixlore.dev>
In-Reply-To: <186548.rc945303063@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev> <186548.rc945303063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#discussion_r945306881
X-GitHub-Login: miangraham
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

Ah ha, so it's for external usage. Got it. Yeah, in that case standalone plugin installation seems like the right answer. There's probably a better version of wrapOBS that would take a major refactor but I'm too green to know what it looks like.
