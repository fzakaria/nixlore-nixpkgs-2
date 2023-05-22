From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Mon, 22 May 2023 17:44:56 +0000
Message-ID: <229767.rc1200836839@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.feb5a3cdcd52@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.feb5a3cdcd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1200836839
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -989,4 +989,40 @@ in {
> [...]
>    };
> +} // optionalAttrs systemdStage1 {
> +  stratisRoot = makeInstallerTest "stratisRoot" {
> +    createPartitions = ''
> +      machine.succeed(
> +        "sgdisk --zap-all /dev/vda",
> +        "sgdisk --new=1:0:+100M --typecode=0:ef00 /dev/vda", # /boot
> +        "sgdisk --new=2:0:+1G --typecode=0:8200 /dev/vda", # swap

Can swap be in the pool as an LVM volume or something? Not necessary, but seems more demonstrative.
