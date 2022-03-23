From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Wed, 23 Mar 2022 06:16:37 +0000
Message-ID: <157207.rc832885594@nixpkgs.nixlore.dev>
In-Reply-To: <157207.patch.da486f7282f8@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.patch.da486f7282f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r832885594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
> @@ -0,0 +1,95 @@
> [...]
> +        mv "$out/bin/$bin" "$out/bin/mullvad-$bin"
> +      done
> +    '' +
> +    # Put distributed assets in-place -- specifically, the
> +    # bootstrap-address-cache is necessary; otherwise, the user will have to run
> +    # the `address_cache` binary and move the contents into place at
> +    # /var/cache/mullvad-vpn/api-ip-address.txt manually. It is unknown at this
> +    # time whether the `ca.crt` is also necessary.

I am pretty sure this is required because it is used for verifications

https://github.com/mullvad/mullvadvpn-app/search?q=ca.crt

https://github.com/mullvad/mullvadvpn-app/blob/c3834e02312bd0ad8ad03e3993dbaf046dfde94f/README.md#repository-structure

> ca.crt - The Mullvad relay server root CA. Bundled with the app and only OpenVPN relays signed by this CA are trusted
