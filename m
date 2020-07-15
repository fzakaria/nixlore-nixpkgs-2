From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Wed, 15 Jul 2020 08:50:47 +0000
Message-ID: <93073.rc454895133@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454835762@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454835762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454895133
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1030,6 +1040,36 @@ in
> [...]
> +        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/var.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/x11.conf"
> +      '')

I think we want to explicitly opt into each of these files, not just blindly take them.
