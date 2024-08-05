From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Mon, 05 Aug 2024 09:06:52 +0000
Message-ID: <242728.rc1703792707@nixpkgs.nixlore.dev>
In-Reply-To: <242728.rc1654966530@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.rc1654966530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1703792707
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -163,13 +166,15 @@ stdenv.mkDerivation (finalAttrs: {
>        "pulseaudio" = pulseSupport;
>        "rfkill" = rfkillSupport;
>        "sndio" = sndioSupport;
> -      "systemd" = false;
> +      "systemd" = true;

This option only enables copying `waybar.service` to the correct location (`PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR`) during the build, nothing else.

The result waybar binary remains identical as the systemd dependency is never used at runtime, so I don't really see a need to allow disabling it. I even believe a `systemdSupport` option would actually confuse people by making them think the waybar binary can depend on and use the systemd dependency at runtime.
