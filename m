From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Thu, 13 Aug 2020 14:15:06 +0000
Message-ID: <95337.rc469983980@nixpkgs.nixlore.dev>
In-Reply-To: <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r469983980
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/switcheroo-control/default.nix b/pkgs/os-specific/linux/switcheroo-control/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    ninja meson pkgconfig glib
> +  ];
> +  buildInputs = [
> +    systemd libgudev
> +  ];
> +  propagatedBuildInputs = [ python3Packages.pygobject3 ];
> +  mesonFlags = [ "-Dsystemdsystemunitdir=${placeholder "out"}/etc/systemd/system" "-Dhwdbdir=${placeholder "out"}/etc/udev/hwdb.d"];
> +  format = "other";

Could you move this between `version` and `src` so that it is immediately obvious?
