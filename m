From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Thu, 13 Aug 2020 14:01:05 +0000
Message-ID: <93073.rc469973748@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc468475818@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc468475818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r469973748
X-GitHub-Login: dasJ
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

You could also `lib.mkForce` the list to get rid of the default packages.
