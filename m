From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Wed, 26 Apr 2023 20:21:11 +0000
Message-ID: <226519.rc1178356272@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1178356272
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fprintd.nix b/pkgs/applications/window-managers/sway/lock-fprintd.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ wayland wayland-protocols libxkbcommon cairo gdk-pixbuf pam fprintd ];
> +
> +  mesonFlags = [
> +    "-Dpam=enabled" "-Dgdk-pixbuf=enabled" "-Dman-pages=enabled"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Screen locker for Wayland";

Too generic for this package IMO. Why not use the GitHub description?: "Screen locker for Wayland with fingerprint support via fprintd"
