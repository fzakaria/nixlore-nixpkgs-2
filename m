From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Sat, 08 Jan 2022 16:17:48 +0000
Message-ID: <140669.rc780682688@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc778364377@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc778364377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r780682688
X-GitHub-Login: aanderse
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

The current container implementation has this option as well: `containers.<name>.timeoutStartSec`. I believe it was @davidak who felt the same and had this option implemented, IIRC.
