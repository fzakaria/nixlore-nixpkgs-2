From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 09:12:44 +0000
Message-ID: <93024.rc454216872@nixpkgs.nixlore.dev>
In-Reply-To: <93024.rc454214643@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.rc454214643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r454216872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
>      sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
>      substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
>        --replace /usr/bin/udevadm /run/current-system/systemd/bin/udevadm
> +    # https://github.com/lvmteam/lvm2/issues/36
> +    substituteInPlace udev/69-dm-lvm-metad.rules.in \
> +      --replace "(BINDIR)/systemd-run" /run/current-system/systemd/bin/systemd-run

No, that's some custom substitution mechanism - see https://github.com/lvmteam/lvm2/blob/master/udev/69-dm-lvm-metad.rules.in#L111 linked in the issue referenced above.
