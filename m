From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: init at 1.6.1
Date: Wed, 04 Jan 2023 15:32:01 +0000
Message-ID: <201295.rc1061606526@nixpkgs.nixlore.dev>
In-Reply-To: <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
References: <201295@nixpkgs.nixlore.dev> <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201295#discussion_r1061606526
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "IMOBILEDEV_DIR=${libimobiledevice}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/obs/obs-plugins/droidcam-obs
> +    mkdir -p $out/lib/obs-plugins
> +    cp build/droidcam-obs.so $out/lib/obs-plugins
> +    ln -s build/droidcam-obs.so $out/share/obs/obs-plugins/droidcam-obs

Is this file required? The `$out/lib/droidcam-obs.so` file should be enough for OBS to load the plugin.

If it is required: This is a dangling symlink, as the `build/` directory only exists during the build. The line should instead be `ln -s
$out/lib/obs-plugins/droidcam-obs.so $out/share/obs/obs-plugins/droidcam-obs`
