From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Fri, 19 Feb 2021 18:31:19 +0000
Message-ID: <113356.rc579391788@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r579391788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ++ lib.optional withTotemPlParser totem-pl-parser
> +  # ++ lib.optional withGrilo grilo
> +  # ++ lib.optional withRygel rygel
> +  ;
> +
> +  CPPFLAGS = [ "-DHAVE_PARANOIA_NEW_INCLUDES" ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";

```suggestion
  NIX_CFLAGS_COMPILE = "-I${lib.getDev gst_all_1.gst-plugins-base}/include/gstreamer-1.0";
```
