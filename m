From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Thu, 24 Mar 2022 03:48:30 +0000
Message-ID: <157207.rc833892362@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc832885594@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc832885594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r833892362
X-GitHub-Login: cole-h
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

OpenVPN doesn't even work with this right now... It seems like they require using their fork of OpenVPN... Sighhhhhhh.

https://github.com/mullvad/openvpn/tree/mullvad-patches

Trying to use OpenVPN with this fails:
```
2022-03-23 20:23:15 PLUGIN_INIT: plugin /home/vin/workspace/vcs/nixpkgs/master/test-dir/libtalpid_openvpn_plugin.so expressed interest in unsupported plugin types: [want=0x00009005, have=0x00007fff]
```
where `0x00009005` == `0b1001000000000101`, which has the `1 << 15`th bit set (which is invalid in "normal" OpenVPN: https://github.com/OpenVPN/openvpn/blob/2612125d7cf5e3c8687a3fab8fba61670ac12f35/include/openvpn-plugin.h.in#L131, but implemented in their patchset: https://github.com/mullvad/openvpn/blob/b45b090c81e7b4f2dc938642af7a1e12f699f5c5/include/openvpn-plugin.h.in#L134).

...I really don't want to package their patchset for OpenVPN...
