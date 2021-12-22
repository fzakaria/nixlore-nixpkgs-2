From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 22 Dec 2021 14:25:57 +0000
Message-ID: <95098.rc773926493@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473249784@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r773926493
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        glib
> +        gnome3.gtk
> +      ];
> +    in
> +    ''
> +      gappsWrapperArgs+=(
> +        --prefix MONO_PATH : "${gtk-sharp-3_0}/lib/mono/gtk-sharp-3.0"
> +        --prefix LD_LIBRARY_PATH : "${libPath}"

Still not found a way to avoid using `LD_LIBRARY_PATH`. But the present code works. And the update from 1.6 to 1.7.2 made the packaging a little easier (not having to patch files).
