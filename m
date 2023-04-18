From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 19:14:14 +0000
Message-ID: <226514.rc1170469899@nixpkgs.nixlore.dev>
In-Reply-To: <226514.rc1170184229@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev> <226514.rc1170184229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170469899
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
> @@ -31,16 +40,58 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
> [...]
> +    nativeBuildInputs = [ makeWrapper ];
> +    buildInputs = [
> +      dnscrypt-proxy2
> +      iproute2
> +      obfs4
> +      openvpn
> +      wireguard-tools
> +      wirelesstools

It was needed before, but with the new patch (hardcoded paths to binaries), it is no longer necessary.
