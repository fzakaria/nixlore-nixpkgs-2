From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 19:54:57 +0000
Message-ID: <243244.rc1262996866@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262400776@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262400776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262996866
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

i grabbed these from [crates/server/src/authority/zone_type.rs](https://github.com/bluejekyll/trust-dns/tree/main/crates/server/src/authority/zone_type.rs#L14). i couldn't find any better documentation in trust-dns for this option. Master/Slave is at least fairly standard jargon in DNS, not sure about the rest... maybe we could link to some docs outside of trust-dns if the others are standard names.
