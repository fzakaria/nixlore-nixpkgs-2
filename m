From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Wed, 02 Mar 2022 14:09:40 +0000
Message-ID: <156461.rc817725657@nixpkgs.nixlore.dev>
In-Reply-To: <156461.patch.9fcfb14035fa@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev> <156461.patch.9fcfb14035fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#discussion_r817725657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/viper4linux/default.nix b/pkgs/applications/audio/viper4linux/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -D viper -t $out/bin
> +    mkdir -p $out/etc/viper4linux
> +    cp -r viper4linux/* $out/etc/viper4linux
> +
> +    wrapProgram "$out/bin/viper" \
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ gst_all_1.gstreamer.dev ]}  \
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${gst_all_1.gst-plugins-viperfx}/lib/gstreamer-1.0:${gst_all_1.gst-plugins-good}/lib/gstreamer-1.0 \
> +      --prefix LD_LIBRARY_PATH :  ${libviperfx}/lib

```suggestion
      --prefix LD_LIBRARY_PATH : ${libviperfx}/lib
```
