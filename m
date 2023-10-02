From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 02 Oct 2023 17:20:30 +0000
Message-ID: <257525.rc1342958555@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1342958555
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1095,44 @@ in
> [...]
> +          ];
> +          unitConfig.DefaultDependencies = "no";
> +          serviceConfig.Type = "oneshot";
> +          script = ''
> +            umount /clevis-${name}
> +          '';
> +        })
> +        devicesWithClevis));

Rather than making this two different services, I'd just make this one service with an `ExecStop`, `conflicts = ["initrd-switch-root.target" "shutdown.target"];`, and `RemainAfterExit = true;`. Ironically, I *was* going to ask why you have `RemainAfterExit` in the service since it isn't doing anything as is, but this change would require it.
