From: "wgledbetter" <wgledbetter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sat, 05 Sep 2026 02:35:23 +0000
Message-ID: <225601.rc3939164227@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3938954167@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3938954167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3939164227
X-GitHub-Login: wgledbetter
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

If `type` is exposed to the submodules, then I feel like there shouldn't be different `clientTunnels` and `serverTunnels` options. To me, it seems like there should either be an `xxxTunnels` for each type, or just a single `tunnels` attrset. But before this PR, the "in" and "out" tunnel types were represented by an enum, so maybe it could just revert to that implementation. Which way do you think would be a better path?
