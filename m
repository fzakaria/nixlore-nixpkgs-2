From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 17:07:31 +0000
Message-ID: <257525.rc1370552581@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370552581
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1096,39 @@ in
> [...]
> +              chmod 400 /clevis-${name}/decrypted
> +            '';
> +            conflicts = [ "initrd-switch-root.target" "shutdown.target" ];
> +            unitConfig.DefaultDependencies = "no";
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RemainAfterExit = true;
> +              ExecStop = "umount clevis-${name}";

Leading `/` in the path name.
