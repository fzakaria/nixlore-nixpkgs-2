From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Wed, 05 Jul 2023 22:59:34 +0000
Message-ID: <238702.rc1253735709@nixpkgs.nixlore.dev>
In-Reply-To: <238702.rc1235277390@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev> <238702.rc1235277390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#discussion_r1253735709
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wsl-vpnkit/default.nix b/pkgs/tools/networking/wsl-vpnkit/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp wsl-vpnkit $out/bin
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/wsl-vpnkit" \
> +      --prefix PATH : "${lib.makeBinPath [ dnsutils gawk iproute2 iptables iputils wget ]}"

I have rebased with these changes now. Seems the latest version of `gvproxy` also renamed vm to `gvforwarder`.
