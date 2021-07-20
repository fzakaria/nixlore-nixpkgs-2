From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Tue, 20 Jul 2021 22:07:53 +0000
Message-ID: <130625.rc673525742@nixpkgs.nixlore.dev>
In-Reply-To: <130625.patch.42c677174442@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.patch.42c677174442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r673525742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
> @@ -35,6 +35,10 @@ stdenv.mkDerivation (common // {
>        --replace /usr/bin/logger ${util-linux}/bin/logger \
>        --replace chgrp ${coreutils}/bin/chgrp \
>        --replace "PATH='/sbin:/bin:/usr/sbin:/usr/bin'" ""
> +    substituteInPlace $RAZER_RULES_OUT \
> +      --replace plugdev openrazer
> +    substituteInPlace $RAZER_MOUNT_OUT \
> +      --replace plugdev openrazer

Please move those into the ones above.
