From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Sat, 19 Nov 2022 19:43:04 +0000
Message-ID: <199150.rc1027133946@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.9d7e9c5965c7@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.9d7e9c5965c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1027133946
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
> @@ -157,6 +163,22 @@ let
> [...]
> +          templates.path = mkdir ./templates.yaml;
> +          muteTimings.path = mkdir ./mute-timings.yaml;
> +        };
> +      };
> +    };
>    };
>  
>    nodes = builtins.mapAttrs (_: val: mkMerge [ val baseGrafanaConf ]) extraNodeConfs;

(not a blocker, fine to fix this later IMHO) wouldn't it make more sense to have 3 separate tests for this rather than a single, more resource-intensive test which goes through all 3 variants serially?
