From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 20:10:59 +0000
Message-ID: <243244.rc1263010223@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262400776@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262400776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1263010223
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +        '';
> +      };
> +      zone_type = mkOption {
> +        type = types.enum [ "Primary" "Secondary" "Hint" "Forward" ];
> +        default = "Primary";
> +        description = mdDoc ''
> +          One of:
> +          - "Primary" (the master, authority for the zone).

alright, the BIND docs explain these options. trust-dns supports only a subset of them, but i think it'll be a good reference to link to regardless: <https://bind9.readthedocs.io/en/v9_18_4/reference.html#type>
