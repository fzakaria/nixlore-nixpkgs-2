From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 00:16:52 +0000
Message-ID: <93073.rc454021662@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc453879649@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc453879649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454021662
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -992,24 +1008,10 @@ in
> [...]
> -      "tmpfiles.d/systemd-tmp.conf".source = "${systemd}/example/tmpfiles.d/systemd-tmp.conf";
> -      "tmpfiles.d/tmp.conf".source = "${systemd}/example/tmpfiles.d/tmp.conf";
> -      "tmpfiles.d/var.conf".source = "${systemd}/example/tmpfiles.d/var.conf";
> -      "tmpfiles.d/x11.conf".source = "${systemd}/example/tmpfiles.d/x11.conf";
> +      "tmpfiles.d".source = (pkgs.symlinkJoin {
> +        name = "tmpfiles.d";
> +        paths = cfg.tmpfiles.packages;
> +      }) + "/lib/tmpfiles.d";

Like this?
