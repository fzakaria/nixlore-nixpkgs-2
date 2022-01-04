From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:22:36 +0000
Message-ID: <140669.rc778364377@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778364377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
> @@ -0,0 +1,571 @@
> [...]
> +                "/dev/mapper/control rw"
> +                "block-device-mapper rw"
> +              ];
> +              X-ActivationStrategy = activation.strategy;
> +              ExecStart = [
> +                ""
> +                "${config.systemd.package}/bin/systemd-nspawn ${credentials} --quiet --keep-unit --boot --network-veth --settings=override --machine=%i"
> +              ];

I think we should make TimeoutStartSec configurable. Some services like hound-search can take a bit to start up and if the container does not reach multi-user.target in the default timeout of I think 30 seconds it gets completely killed.

Also I think we want to set ``wantedBy=multi-user.target`` to automatically start it on system reboot.
