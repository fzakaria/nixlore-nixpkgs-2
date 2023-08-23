From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:36:45 +0000
Message-ID: <249502.rc1302754477@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302754477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -76,17 +179,251 @@ in
> [...]
> +                  readBuckets = ["mybucket"];
> +                  tokenFile = "/run/secrets/mytoken";
> +                };
> +              };
> +            }
> +          '';
> +          default = {};
> +          type = types.attrsOf (types.submodule (organizationSubmod: let

Also we may move these submodule declarations to the let/in block above, making the module less cluttered.
