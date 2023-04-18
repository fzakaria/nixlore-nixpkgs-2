From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 15:07:58 +0000
Message-ID: <226514.rc1170183083@nixpkgs.nixlore.dev>
In-Reply-To: <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev> <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170183083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
> @@ -31,16 +40,58 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
> [...]
> +      install -Dm400 $src/daemon/References/common/etc/ca.crt "$out/etc/ca.crt"
> +      install -Dm400 $src/daemon/References/common/etc/ta.key "$out/etc/ta.key"
> +      install -Dm400 $src/daemon/References/common/etc/dnscrypt-proxy-template.toml "$out/etc/dnscrypt-proxy-template.toml"
> +
> +      patchShebangs --build $out/etc/firewall.sh
> +      patchShebangs --build $out/etc/splittun.sh
> +      patchShebangs --build $out/etc/client.down
> +      patchShebangs --build $out/etc/client.up

```suggestion
      patchShebangs --build $out/etc/firewall.sh $out/etc/splittun.sh $out/etc/client.down $out/etc/client.up
```
