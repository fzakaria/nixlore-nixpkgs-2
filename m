From: "mdnight" <mdnight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sun, 16 Jan 2022 17:17:19 +0000
Message-ID: <132082.rc785471154@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.55a619461421@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.55a619461421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r785471154
X-GitHub-Login: mdnight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/
> +    sed -i 's;ExecStart=.*;;g' unpacked/usr/lib/systemd/system/nordvpnd.service
> +    cp -r unpacked/* $out/
> +    mv $out/usr/* $out/
> +    mv $out/sbin/nordvpnd $out/bin/
> +    rm -r $out/sbin
> +    rm $out/var/lib/nordvpn/openvpn
> +    ln -s ${openvpn}/bin/openvpn $out/var/lib/nordvpn/openvpn

Not sure about this tbh. I suspect NordVPN client uses patched  `openvpn` to provide obfuscation (and probably some other features), because when I try to run obfuscated connection, I see this:

`Jan 16 19:07:28 nixos nordvpnd[1385]: 2022/01/16 19:07:28 [INFO] Options error: Unrecognized option or missing or extra parameter(s) in /var/lib/nordvpn/data/.config.ovpn:21: scramble (2.5.2)`

![image](https://user-images.githubusercontent.com/2827204/149670406-cf9ffdaf-f2e3-4841-9432-f293eb17ae83.png)

FYI: https://tunnelblick.net/cOpenvpn_xorpatch.html
