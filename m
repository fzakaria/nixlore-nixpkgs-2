From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Thu, 21 Apr 2022 12:45:51 +0000
Message-ID: <163170.rc855145920@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r855145920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -29,13 +39,34 @@ mkDerivation rec{
> [...]
> +    gst_all_1.gstreamer
>    ];
>  
> +  qtWrapperArgs = lib.optionals usePulseaudio [
> +    "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gst_all_1.gstreamer.out}/lib/gstreamer-1.0"
> +    "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gst_all_1.gst-plugins-good}/lib/gstreamer-1.0"
> +    "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gst_all_1.gst-plugins-base}/lib/gstreamer-1.0"
> +  ];

This could probably use something similar to https://github.com/NixOS/nixpkgs/blob/831a344b8bdb9bfe78aed47e51320b0ef699d198/pkgs/tools/networking/gmrender-resurrect/default.nix#L7
