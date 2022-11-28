From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 15:03:11 +0000
Message-ID: <203415.rc1033655833@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033470921@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033470921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1033655833
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
> @@ -0,0 +1,77 @@
> [...]
> +    --initrd="$initrd" \
> +    --append="$kernelParams" \
> +    -- "$kexecTree/kernel"
> +
> +cleanup
> +
> +if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
> +    systemctl kexec

My environment:
Azure b1s debian Gen2 x86_64

It is hard for me to debug why `systemctl kexec` do not work. I switch to normal `kexec -e`
