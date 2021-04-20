From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Tue, 20 Apr 2021 16:49:16 +0000
Message-ID: <119904.rc616867609@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r616867609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    "--sbindir=${placeholder "out"}/bin"
> +    "--localstatedir=/var"
> +    "--sysconfdir=/etc"
> +    "--without-distro"
> +  ];
> +
> +  makeFlags = [
> +    "SHELL=${stdenv.shell}"

Should we use runtimeShell here?
