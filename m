From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Tue, 29 Nov 2022 12:26:35 +0000
Message-ID: <203415.rc1034689701@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033470921@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033470921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034689701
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

Another problem is the following:

```
[root@nixos:~]# sudo systemctl kexec
No kexec kernel loaded and autodetection failed.
Automatic loading works only on systems booted with EFI.
```

On providers like Hetzner and some cloud providers there is no EFI support. So at minimum a check for efi would be needed.
