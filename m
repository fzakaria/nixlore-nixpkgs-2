From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Sun, 19 Feb 2023 10:05:09 +0000
Message-ID: <140669.rc1111205904@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc778363306@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc778363306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1111205904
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

OK, actually this shouldn't be relevant anymore because of the `! -d` check above (the `|| true` was added before that if existed). Fixed.
