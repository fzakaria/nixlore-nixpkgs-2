From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 11 Aug 2020 10:18:37 +0000
Message-ID: <93073.rc468475818@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r468475818
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -992,24 +1011,18 @@ in
> [...]
> -      "tmpfiles.d/static-nodes-permissions.conf".source = "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf";
> -      "tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
> -      "tmpfiles.d/systemd-nologin.conf".source = "${systemd}/example/tmpfiles.d/systemd-nologin.conf";
> -      "tmpfiles.d/systemd-nspawn.conf".source = "${systemd}/example/tmpfiles.d/systemd-nspawn.conf";
> -      "tmpfiles.d/systemd-tmp.conf".source = "${systemd}/example/tmpfiles.d/systemd-tmp.conf";
> -      "tmpfiles.d/tmp.conf".source = "${systemd}/example/tmpfiles.d/tmp.conf";
> -      "tmpfiles.d/var.conf".source = "${systemd}/example/tmpfiles.d/var.conf";
> -      "tmpfiles.d/x11.conf".source = "${systemd}/example/tmpfiles.d/x11.conf";

Previously I could disable `tmp.conf` (to keep `/tmp` across reboots) with `environment.etc."tmpfiles.d/tmp.conf".text = "# disabled by me";`. This does not work anymore. How shall I achieve that now? May these .source lines be restored? (I do not see the benefit of the new way.)
