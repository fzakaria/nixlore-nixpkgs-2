From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 20:02:58 +0000
Message-ID: <243244.rc1263003651@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262392866@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262392866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1263003651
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

probably not, actually. listening on localhost makes sense for services that run behind a reverse proxy like nginx, but DNS servers aren't usually proxied like that. "127.0.0.1" wouldn't let trust-dns service queries from external machines, which is what the user probably wants. ~~actually, it's common for machines to run their own DNS "stub resolvers" on 127.0.0.1 port 53 (systemd-resolved does this), and trust-dns would get in the way there.~~ (systemd's stub resolve runs on the 127.0.0.0/24 subnet, but on a different address than 127.0.0.1, so no conflict).

i should document that trust-dns accepts `"*"` to listen on all addresses. if this works alongside systemd-resolved, it might be an OK default too.

i think i'll throw in an `openFirewall` option also.
