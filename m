From: "GrahamDennis" <GrahamDennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option for named network interfaces
Date: Mon, 22 May 2023 22:42:25 +0000
Message-ID: <233350.rc1201258068@nixpkgs.nixlore.dev>
In-Reply-To: <233350.rc1200774722@nixpkgs.nixlore.dev>
References: <233350@nixpkgs.nixlore.dev> <233350.rc1200774722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233350#discussion_r1201258068
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -18,24 +18,41 @@ let
> [...]
>              }];
>          });
>  
> +      qemuOptions = lib.flatten (forEach interfacesNumbered ({ fst, snd }:
> +        qemu-common.qemuNICFlags snd fst.vlan config.virtualisation.test.nodeNumber));
> +      udevRules = forEach interfacesNumbered ({ fst, snd }:
> +        # MAC Addresses for QEMU network devices are lowercase, and udev string comparison is case-sensitive.
> +        "SUBSYSTEM==\"net\",ACTION==\"add\",ATTR{address}==\"${toLower(qemu-common.qemuNicMac fst.vlan config.virtualisation.test.nodeNumber)}\",NAME=\"${fst.name}\"");

done. I've also rebased on master after the 23.05 release branched.
