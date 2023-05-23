From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Tue, 23 May 2023 14:17:41 +0000
Message-ID: <229767.rc1202419717@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1200836839@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1200836839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1202419717
X-GitHub-Login: mberndt123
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

No, Stratis is unrelated to LVM and a simpler design. There are no logical volumes like in LVM, so you can't swap directly on a stratis pool. You could create a swap file on top of a stratis fs, but I wouldn't see the point.
