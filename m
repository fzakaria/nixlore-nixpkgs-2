From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: improve codec support
Date: Sat, 21 Nov 2020 08:53:38 +0000
Message-ID: <104473.rc528170183@nixpkgs.nixlore.dev>
In-Reply-To: <104473.patch.d5ce08c1f919@nixpkgs.nixlore.dev>
References: <104473@nixpkgs.nixlore.dev> <104473.patch.d5ce08c1f919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104473#discussion_r528170183
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -409,7 +409,11 @@ in (mkDrv rec {
>        librevenge libe-book libmwaw glm ncurses epoxy
>        libodfgen CoinMP librdf_rasqal gnome3.adwaita-icon-theme gettext
>      ]
> -    ++ (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good ])
> +    ++ (with gst_all_1; [
> +      gstreamer
> +      gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly

This is just setting `$GST_PLUGIN_SYSTEM_PATH_1_0` correctly, so not a lot to it
