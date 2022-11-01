From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 01 Nov 2022 11:30:23 +0000
Message-ID: <195473.rc1010332463@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1010332463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
> @@ -0,0 +1,166 @@
> [...]
> +        --prefix PATH : "${gnome.zenity}/bin"
> +
> +      # fix Icon line in the desktop file (#48062)
> +      sed -i "s:^Icon=.*:Icon=spotify-client:" "$out/share/spotify/spotify.desktop"
> +
> +      # Desktop file
> +      mkdir -p "$out/share/applications/"
> +      cp "$out/share/spotify/spotify.desktop" "$out/share/applications/"

Why not symlink?
