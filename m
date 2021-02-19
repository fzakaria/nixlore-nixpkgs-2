From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Fri, 19 Feb 2021 18:31:35 +0000
Message-ID: <113356.rc579391947@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r579391947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
> +
> +  postInstall = ''
> +    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> +
> +    install -m 444 data/${pname}.desktop $out/share/applications
> +    install -d $out/share/pixmaps
> +    install -m 444 data/${pname}.1 $out/share/man/man1/

Please use installManPage.
