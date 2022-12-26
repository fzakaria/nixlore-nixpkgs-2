From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Mon, 26 Dec 2022 01:35:11 +0000
Message-ID: <166858.rc1057022768@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1057022768
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd-qemu.nix b/nixos/tests/lxd-qemu.nix
> @@ -0,0 +1,119 @@
> [...]
> +    machine.succeed("mkdir /var/lxd-pool")
> +
> +    machine.succeed(
> +        "cat ${./common/lxd/config.yaml} | lxd init --preseed"
> +    )
> +
> +    machine.succeed(
> +        "lxc image import ${lxd-image-metadata}/*/*.tar.xz ${lxd-image-rootfs}/*/*.tar.xz --alias nixos"

this is currently running the test using the regular (cgroup) container type

for this to be fixed there would need to be a qemu lxd image. this would be mostly a basic qemu image, plus the lxd defaults and wrapped in tar with metadata
