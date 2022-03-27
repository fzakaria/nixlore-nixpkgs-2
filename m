From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Sun, 27 Mar 2022 16:42:06 +0000
Message-ID: <157207.rc835933334@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc835914729@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc835914729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r835933334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
> @@ -0,0 +1,107 @@
> [...]
> +      ln -s ${bootstrap-address-cache} $out/share/api-ip-address.txt
> +    '' +
> +    # Files necessary for OpenVPN tunnels to work.
> +    ''
> +      cp dist-assets/ca.crt $out/share
> +      ln -s ${openvpn-mullvad}/bin/openvpn $out/share
> +      ln -s ${shadowsocks-rust}/bin/sslocal $out/share
> +      ln -s $out/lib/libtalpid_openvpn_plugin.so $out/share

What do you think about moving things under ``$out/share/mullvad``? I think that would be cleaner and wouldn't place some random looking things under `$out/share` or wouldn't that work?
