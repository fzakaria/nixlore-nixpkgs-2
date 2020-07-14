From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 12:46:35 +0000
Message-ID: <93073.rc454329704@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454329704
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1030,6 +1040,36 @@ in
> [...]
> +        cd $out/lib/tmpfiles.d
> +
> +        ln -s "${systemd}/example/tmpfiles.d/home.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/journal-nocow.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"

We we should add this during `nixos/modules/system/boot/systemd-nspawn.nix` (but unconditionally, as we want to have the tmpfiles set up when running systemd-nspawn imperatively)
