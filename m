From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 21:47:08 +0000
Message-ID: <140669.rc778409686@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc778364377@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc778364377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778409686
X-GitHub-Login: Ma27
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

Hmm, may I ask what's wrong with setting `systemd.services."systemd-nspawn@foo".serviceConfig.TimeoutStartSec` as needed?
