From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-camera: init at 1.4.8
Date: Mon, 20 Feb 2023 02:40:23 +0000
Message-ID: <216738.rc1111404031@nixpkgs.nixlore.dev>
In-Reply-To: <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
References: <216738@nixpkgs.nixlore.dev> <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216738#discussion_r1111404031
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "-I${gst_all_1.gstreamer.dev}/include/gstreamer-1.0"
> +    "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
> +  ];
> +
> +  # qt5integration must be placed before qtsvg in QT_PLUGIN_PATH
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ffmpegthumbnailer gst_all_1.gstreamer gst_all_1.gst-plugins-base libusb1 libv4l portaudio (lib.getLib systemd) ]}"

`makeLibraryPath` calls `getLib` automatically.
