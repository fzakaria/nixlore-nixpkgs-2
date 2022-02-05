From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: patch solo5-virtio-mkimage to use our Syslinux, etc
Date: Sat, 05 Feb 2022 20:32:13 +0000
Message-ID: <158254.rc800097308@nixpkgs.nixlore.dev>
In-Reply-To: <158254.rc800076690@nixpkgs.nixlore.dev>
References: <158254@nixpkgs.nixlore.dev> <158254.rc800076690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158254#discussion_r800097308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/solo5/default.nix b/pkgs/os-specific/solo5/default.nix
> @@ -47,6 +48,14 @@ in stdenv.mkDerivation {
> [...]
>  
> +    substituteInPlace $out/bin/solo5-virtio-mkimage \
> +      --replace "/usr/lib/syslinux" "${syslinux}/share/syslinux" \
> +      --replace "/usr/share/syslinux" "${syslinux}/share/syslinux" \
> +      --replace "cp " "cp --no-preserve=mode "
> +
> +    wrapProgram $out/bin/solo5-virtio-mkimage \
> +      --prefix PATH : ${lib.makeBinPath [ dosfstools mtools parted syslinux ]}

I've noticed some stuff in nixpkgs breaks with busybox/toybox, but until we have a policy on this I'd rather avoid having multiple coreutils builds sitting on my machine.
