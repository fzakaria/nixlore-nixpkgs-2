From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Mon, 08 May 2023 11:24:25 +0000
Message-ID: <229767.rc1187331296@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.feb5a3cdcd52@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.feb5a3cdcd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1187331296
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1017,4 +1021,54 @@ in {
> [...]
> +          "mount /dev/stratis/my-pool/nixos /mnt",
> +          "mkdir -p /mnt/boot",
> +          "mount /dev/vda1 /mnt/boot"
> +      )
> +    '';
> +    bootLoader = "systemd-boot";
> +    extraInstallerConfig = { modulesPath, ...}: {
> +      imports = [ (modulesPath + "/tasks/stratis.nix") ];

Rather than manually importing this, it should be added to `nixos/modules/module-list.nix`, like all the other modules.
