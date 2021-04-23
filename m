From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Fri, 23 Apr 2021 03:20:08 +0000
Message-ID: <119904.rc618911862@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r618911862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  postPatch = ''
> +    patchShebangs .
> +    substituteInPlace user/v84/drbdadm_usage_cnt.c \
> +      --replace '			"/lib/drbd");' \
> +                '			"${placeholder "out"}/lib/drbd");'
> +    substituteInPlace user/v9/drbdsetup_linux.c \
> +      --replace '		ret = system("/sbin/modprobe drbd");' \
> +                '		ret = system("${kmod}/bin/modprobe drbd");'

The tabs aren't required here, right?
