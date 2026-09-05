From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sat, 05 Sep 2026 02:07:58 +0000
Message-ID: <225601.rc3939098913@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3938954167@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3938954167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3939098913
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,553 @@
> [...]
> -              config = {
> -                name = mkDefault name;
> -              };
> -            }
> +      gen = attr: {
> +        conf = genConfig "i2pd.conf" (credSubstituteRec attr cfg.settings);
> +        tunconf = genTunnels "i2pd-tunnels.conf" (
> +          lib.mapAttrs' (k: v: lib.nameValuePair "client-${k}" (v // { "type" = "client"; })) (

This does indeed look broken.

Looking at the upstream docs, it seems like there are yet more variants than client and udpclient. Maybe `type` should rather be moved to be a option on the `*Tunnels` submodules instead of being hardcoded with `//`.

Not sure if it would still make sense to keep `client` as the default value. (EDIT: it seems like it was defaulting to `client` before, should probably keep it)
