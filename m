From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Thu, 03 Sep 2020 08:21:48 +0000
Message-ID: <96951.rc482797025@nixpkgs.nixlore.dev>
In-Reply-To: <96951.rc481865227@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev> <96951.rc481865227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#discussion_r482797025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix b/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    gst_all_1.gst-rtsp-server
> +    networkmanager
> +    libpulseaudio
> +  ];
> +
> +  # It needs this but it doesn't search for it during meson's config and without
> +  # this the build fails
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

The fix is easy enough and I suggested it upstream at https://gitlab.gnome.org/GNOME/gnome-network-displays/-/merge_requests/147 . I used that merge request patch applied instead of the `-I` workaround, with a link to both downstream and upstream issues.
