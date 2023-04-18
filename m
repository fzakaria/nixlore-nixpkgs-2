From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 15:08:50 +0000
Message-ID: <226514.rc1170184229@nixpkgs.nixlore.dev>
In-Reply-To: <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev> <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170184229
X-GitHub-Login: SuperSandro2000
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

Are those even used somewhere? buildInputs is not affecting the usage of wrapProgram below.
