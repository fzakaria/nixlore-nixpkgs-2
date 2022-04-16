From: "linuxhw" <linuxhw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sat, 16 Apr 2022 00:51:41 +0000
Message-ID: <168787.rc851566204@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851566204
X-GitHub-Login: linuxhw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        pciutils
> +        usbutils
> +        edid-decode
> +      ];
> +      recommendedPrograms = [
> +        mcelog
> +        hdparm
> +        systemd # (systemd-analyze)

I don't think it's a good idea to require installation of systemd.

The tool should probe for systemd-analyze only if systemd is already installed and used by the computer owner.
