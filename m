From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Sat, 15 Jul 2023 09:04:54 +0000
Message-ID: <243244.rc1264364201@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262392866@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262392866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1264364201
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +          - [Example settings](https://github.com/bluejekyll/trust-dns/blob/main/tests/test-data/test_configs/example.toml)
> +        '';
> +        type = types.submodule {
> +          freeformType = toml.type;
> +          options = {
> +            listen_addrs_ipv4 = mkOption {
> +              type = types.listOf types.str;
> +              default = [];

i've made trust-dns listen on all interfaces by default, as that's the same behavior we use for [bind](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/bind.nix#L176).

on the other hand, i decided not to add `openFirewall`, as it'd be difficult to write the rule which reliably opens all ports the user wants, and only those ports: some deployments will be just UDP port 53, others TCP and UDP, still more will add DNS over TLS (default 853), etc.

i don't have a strong preference on either of these though, happy to change if there's disagreement.
