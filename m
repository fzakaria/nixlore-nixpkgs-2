From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 16:18:38 +0000
Message-ID: <226830.rc1181692589@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173657371@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173657371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181692589
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdwatcher.nix b/nixos/modules/services/networking/birdwatcher.nix
> @@ -0,0 +1,131 @@
> [...]
> +        type = types.listOf types.str;
> +        example = [ "-worker-pool-size 16" "-6" ];
> +        description = lib.mdDoc ''
> +          Flags to append to the program call
> +        '';
> +      };
> +
> +      settings = mkOption {

I tried that but it broke down when trying to build something like that:
```
          [server]
          allow_from = []
          allow_uncached = false
          modules_enabled = ["status",
                             "protocols",
                             "protocols_bgp",
                             "protocols_short",
                             "routes_protocol",
                             "routes_peer",
                             "routes_table",
                             "routes_table_filtered",
                             "routes_table_peer",
                             "routes_filtered",
                             "routes_prefixed",
                             "routes_noexport",
                             "routes_pipe_filtered_count",
                             "routes_pipe_filtered"
                            ]
```
For the alice-lg module it worked fine so I used it for that.
