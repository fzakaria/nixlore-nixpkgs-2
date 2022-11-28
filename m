From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 12:16:13 +0000
Message-ID: <203415.rc1033470921@nixpkgs.nixlore.dev>
In-Reply-To: <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1033470921
X-GitHub-Login: Mic92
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

@mlyxshi in those cases where it failed to load, would it brick the system? If not we could just try a normal kexec in case `systemctl kexec` fails.
