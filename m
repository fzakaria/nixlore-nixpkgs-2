From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 14:13:02 +0000
Message-ID: <241973.rc1320778065@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320744335@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320744335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320778065
X-GitHub-Login: 999eagle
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

Added `::` here.
