From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 23 Oct 2023 17:56:19 +0000
Message-ID: <257525.rc1369053270@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1369053270
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1096,42 +1096,33 @@ in
> [...]
> +            ];
> +            script = ''
> +              mkdir -p /clevis-${name}
> +              mount -t ramfs none /clevis-${name}
> +              clevis decrypt < /etc/clevis/${name}.jwe > /clevis-${name}/decrypted
> +              chmod 400 /clevis-${name}/decrypted
> +            '';
> +            conflicts = [ "initrd-switch-root.target" "shutdown.target" ];

There also needs to be an ordering between this unit and these conflicting ones. It doesn't matter if the ordering is before or after (though before is typical); when there is *any* ordering between two units, and one is being stopped at the same time that the other is being started, the stop happens before the start. Without the ordering, however, the stop can happen simultaneously, which is especially problematic when isolating something like `initrd-switch-root.target`.
