From: "andrew-hoff" <andrew-hoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Mon, 20 Jun 2022 14:39:00 +0000
Message-ID: <178290.rc901748324@nixpkgs.nixlore.dev>
In-Reply-To: <178290@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#discussion_r901748324
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -58,24 +58,42 @@ rec {
> [...]
>                        prefixLength = 24;
>                    } ];
>                  });
>  
> +              qemuOptions = flatten (forEach interfacesNumbered ({ fst, snd }:
> +                qemu-common.qemuNICFlags snd fst.vlan m.snd));
> +              udevRules = forEach interfacesNumbered ({ fst, snd }:
> +                "SUBSYSTEM==\"net\",ACTION==\"add\",ATTR{address}==\"${qemu-common.qemuNicMac fst.vlan m.snd}\",NAME=\"${fst.name}\"");

I chose to use udev rules rather than `systemd.network.links` because in the latter case, systemd ignores all but one file that applies to a given interface. I did not want to preclude users from using that module elsewhere.
