From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:40:06 +0000
Message-ID: <239801.rc1303345880@nixpkgs.nixlore.dev>
In-Reply-To: <239801.rc1303338070@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.rc1303338070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303345880
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [
> +    python3Packages.python-daemon
> +    hddtemp
> +    hdparm
> +    smartmontools
> +  ];
> +
> +  postInstall = ''

There exists a nixos module for hddtemp: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/hardware/sensor/hddtemp.nix

I think it should be OK to have an After= relationship with a service that may not exist.  After= only has an effect if two units are started together, according to the [systemd.unit docs]( https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Before=), and if hddtemp is enabled together with hddfancontrol then it will be beneficial for hddtemp to be started first.
