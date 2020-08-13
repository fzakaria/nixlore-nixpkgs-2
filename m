From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Thu, 13 Aug 2020 14:15:35 +0000
Message-ID: <95337.rc469984321@nixpkgs.nixlore.dev>
In-Reply-To: <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r469984321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/switcheroo-control/default.nix b/pkgs/os-specific/linux/switcheroo-control/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ python3Packages.pygobject3 ];
> +  mesonFlags = [ "-Dsystemdsystemunitdir=${placeholder "out"}/etc/systemd/system" "-Dhwdbdir=${placeholder "out"}/etc/udev/hwdb.d"];
> +  format = "other";
> +  meta = with lib; {
> +    description = "D-Bus service to check the availability of dual-GPU";
> +    homepage = "https://gitlab.freedesktop.org/hadess/switcheroo-control/";
> +    changelog = "https://gitlab.freedesktop.org/hadess/switcheroo-control/-/blob/${version}/NEWS";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
