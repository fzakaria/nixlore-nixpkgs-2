From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 12:21:03 +0000
Message-ID: <169116.rc1162735990@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1162735990
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -59,6 +59,13 @@ in
>        cp -pv ${pkgs.glibc}/lib/libnss_dns.so.2 $out/lib
>      '';
>  
> +    boot.initrd.systemd.storePaths = [
> +      "${pkgs.openvpn}/bin/openvpn"
> +      "${pkgs.iproute2}/bin/ip"
> +      "${pkgs.glibc}/lib/libresolv.so.2"
> +      "${pkgs.glibc}/lib/libnss_dns.so.2"

I see the space-constrains, but having "ip" around for debugging might be useful for emergency shells?

And isn't `libnss_dns.so.2` required for things such as sshds UseDNS as well?
