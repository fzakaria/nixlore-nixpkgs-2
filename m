From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: fix icon, shell and iptables
Date: Sat, 18 Feb 2023 16:24:40 +0000
Message-ID: <216473.rc1111056680@nixpkgs.nixlore.dev>
In-Reply-To: <216473.rc1111054353@nixpkgs.nixlore.dev>
References: <216473@nixpkgs.nixlore.dev> <216473.rc1111054353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216473#discussion_r1111056680
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -56,8 +58,9 @@ python3Packages.buildPythonApplication rec {
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>  
> +    patchShebangs $out/lib/waydroid/data/scripts
>      wrapProgram $out/lib/waydroid/data/scripts/waydroid-net.sh \
> -       --prefix PATH ":" ${lib.makeBinPath [ dnsmasq getent iproute2 nftables ]}
> +      --prefix PATH ":" ${lib.makeBinPath [ dnsmasq getent iproute2 iptables nftables ]}

iproute2 is always needed, see https://github.com/waydroid/waydroid/blob/main/data/scripts/waydroid-net.sh#L64. But I thought we can remove nft.
