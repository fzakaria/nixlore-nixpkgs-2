From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 17:18:13 +0000
Message-ID: <95098.rc474826575@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473249784@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474826575
X-GitHub-Login: jtojnar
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

Looking at https://gitlab.gnome.org/GNOME/gnome-subtitles/-/commit/bae6f6d853c70ede461440ce8002913ea1472089#18517c06227b99052bf39e2200684fc54a4f8b8f_3_3, would it be possible to hardcode the library here instead of using `LD_LIBRARY_PATH`?
