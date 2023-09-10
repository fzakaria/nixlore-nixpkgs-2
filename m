From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 10:46:06 +0000
Message-ID: <241973.rc1320744335@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320744335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -764,8 +941,47 @@ in {
> [...]
> +          let
> +            main = cfg.settings.instance_map.main;
> +            listener = lib.findFirst
> +              (
> +                listener:
> +                  listener.port == main.port
> +                  && (lib.any (resource: lib.any (name: name == "replication") resource.names) listener.resources)
> +                  && (lib.any (bind: bind == main.host || bind == "0.0.0.0") listener.bind_addresses)

I always forget which listeners work with IPv6 and which don't, but if the replication listener does, `::` should also be OK I think.
