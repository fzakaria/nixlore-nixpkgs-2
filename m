From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:41:29 +0000
Message-ID: <260580.rc1394086704@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391413502@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391413502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394086704
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
> @@ -0,0 +1,155 @@
> [...]
> +      # Soothe nix-build "suspicions"
> +      chmod -R g-w $out
> +
> +      # GST_PLUGIN_SYSTEM_PATH is specified because Qt6's QGStreamerMediaPlayer calls
> +      # gst_element_factory_make which in turn uses the env variable to perform the lookup.
> +      # Qt6 uses the returned object without checking for NULL which will lead to a SEGFAULT.
> +
> +      wrapProgram $out/opt/viber/Viber \

No. This is an issue with [QtMultimedia](https://github.com/qt/qtmultimedia/blob/697a12f91166b3985756113bc9f88825f2ecc9ea/src/plugins/multimedia/gstreamer/common/qgst_p.h#L421) . I /think/ that the nixpkgs derivation takes care of this properly but this is the bundled version. `wrapQtAppsHook` does not handle this since it is supposed to work for nix-built apps (I think? Otherwise this may be worth adding).
