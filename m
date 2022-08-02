From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-gstreamer: 0.3.3 -> 0.3.4
Date: Tue, 02 Aug 2022 21:47:10 +0000
Message-ID: <184651.rc936053612@nixpkgs.nixlore.dev>
In-Reply-To: <184651.patch.cc26a157cabe@nixpkgs.nixlore.dev>
References: <184651@nixpkgs.nixlore.dev> <184651.patch.cc26a157cabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184651#discussion_r936053612
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
> @@ -10,18 +10,37 @@
> [...]
> +  # - without gst-plugins-base it won't even show proper errors in logs;
> +  # - Without gst-plugins-bad it won't find element "h264parse";
> +  # - gst-vaapi adds "VA-API" to "Encoder type";
> +  # - gst-plugins-ugly adds "x264" to "Encoder type";
> +  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
> +  passthru.obsWrapperArguments =
> +    let
> +      gstreamerHook = v: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${v.out}/lib/gstreamer-1.0";

Does this work?
```suggestion
      gstreamerHook = v: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib v}/lib/gstreamer-1.0";
```
