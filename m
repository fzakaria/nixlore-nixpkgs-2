From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Thu, 13 Aug 2020 21:12:08 +0000
Message-ID: <95337.rc470251223@nixpkgs.nixlore.dev>
In-Reply-To: <95337.rc469983980@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.rc469983980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r470251223
X-GitHub-Login: pasqui23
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

The `format` line?
