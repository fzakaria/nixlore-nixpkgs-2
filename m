From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Sat, 26 Mar 2022 11:37:06 +0000
Message-ID: <157207.rc835754869@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc832885594@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc832885594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r835754869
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

 > https://github.com/mullvad/openvpn/blob/mullvad-patches

The right link is https://github.com/mullvad/openvpn/tree/mullvad-patches

I think we only need those 7 patches https://github.com/OpenVPN/openvpn/compare/release/2.5...mullvad:mullvad-patches and we could override our openvpn.

Edit: Let me quickly do a PR into your fork.
