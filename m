From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Wed, 02 Mar 2022 14:08:37 +0000
Message-ID: <156461.rc817724644@nixpkgs.nixlore.dev>
In-Reply-To: <156461.patch.8a61369c4582@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev> <156461.patch.8a61369c4582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#discussion_r817724644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/viper4linux-gui/default.nix b/pkgs/applications/audio/viper4linux-gui/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    install -D V4L_Frontend $out/bin/viper-gui
> +    wrapProgram $out/bin/viper-gui \
> +      --prefix PATH : ${lib.makeBinPath [ viper4linux gst_all_1.gstreamer.dev ]} \
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gst_all_1.gst-plugins-viperfx}/lib/gstreamer-1.0:${gst_all_1.gst-plugins-good}/lib/gstreamer-1.0
> +    mkdir -p $out/share/icons
> +    cp icons/viper.png $out/share/icons/
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/viper4linux-gui.desktop $out/share/applications/

Please use copyDesktopItems.
