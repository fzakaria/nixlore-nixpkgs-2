From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 12:46:01 +0000
Message-ID: <93073.rc454329415@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454329415
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -992,24 +1008,18 @@ in
> [...]
> -        # Please change the option ‘systemd.tmpfiles.rules’ instead.
> -
> -        ${concatStringsSep "\n" cfg.tmpfiles.rules}
> -      '';
> -
> -      "tmpfiles.d/home.conf".source = "${systemd}/example/tmpfiles.d/home.conf";
> -      "tmpfiles.d/journal-nocow.conf".source = "${systemd}/example/tmpfiles.d/journal-nocow.conf";
> -      "tmpfiles.d/portables.conf".source = "${systemd}/example/tmpfiles.d/portables.conf";

Nice catch! This isn't there as we currently build systemd with `-Dportabled=false`, which is fine for now.
