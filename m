From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Thu, 21 Apr 2022 13:38:43 +0000
Message-ID: <163170.rc855196129@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc855145920@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc855145920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r855196129
X-GitHub-Login: wineee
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

Good idea
