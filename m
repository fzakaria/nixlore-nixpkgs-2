From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sat, 05 Sep 2026 04:22:33 +0000
Message-ID: <225601.rc3939427270@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3938954167@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3938954167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3939427270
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

I believe the naming and the split comes from here: https://docs.i2pd.website/en/latest/user-guide/tunnels/#tunnel-types

But I guess they could both fit into the same attrset? In either case, I don't think an explicit option for each type of tunnel is a good solution.
