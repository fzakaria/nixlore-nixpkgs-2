From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 21:35:37 +0000
Message-ID: <140669.rc778403816@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc778363306@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc778363306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778403816
X-GitHub-Login: Ma27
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

It's a symlink to a store-path as soon as `/init` is executed the first time.
