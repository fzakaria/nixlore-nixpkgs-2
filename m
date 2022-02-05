From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: patch solo5-virtio-mkimage to use our Syslinux, etc
Date: Sat, 05 Feb 2022 16:56:00 +0000
Message-ID: <158254.rc800076690@nixpkgs.nixlore.dev>
In-Reply-To: <158254.patch.745150c20a2a@nixpkgs.nixlore.dev>
References: <158254@nixpkgs.nixlore.dev> <158254.patch.745150c20a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158254#discussion_r800076690
X-GitHub-Login: sternenseemann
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

I guess coreutils as well? In theory docker as well, but probably not a good idea to add to the closure always.
