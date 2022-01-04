From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:20:38 +0000
Message-ID: <140669.rc778363306@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778363306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
> @@ -0,0 +1,571 @@
> [...]
> +      services = listToAttrs (flip map (attrNames cfg) (container:
> +        let
> +          inherit (cfg.${container}) activation credentials;
> +        in nameValuePair "systemd-nspawn@${container}" {
> +          preStart = mkBefore ''
> +            if [ ! -d /var/lib/machines/${container} ]; then
> +              mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
> +              touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true

I wonder: why should those fail?
