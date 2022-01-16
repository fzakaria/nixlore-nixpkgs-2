From: "mdnight" <mdnight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sun, 16 Jan 2022 18:46:55 +0000
Message-ID: <132082.rc785480621@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc785471154@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc785471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r785480621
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

@juliosueiras  looks like it is :thinking: 
I removed these 2 rows to keep original `openvpn`
Also, I created a link `/sbin/ip` because `openvpn` calls it
And it works :tada:
