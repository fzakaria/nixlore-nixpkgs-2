From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Mon, 11 Mar 2024 18:48:16 +0000
Message-ID: <219942.rc1520270487@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1520270487
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,231 @@
> [...]
> +            };
> +          }));
> +        };
> +      };
> +    middleManager = druidServiceOption "Druid middleManager";
> +    router = druidServiceOption "Druid Router";
> +  };
> +  config = mkMerge [

This nested mkMerge is a little confusing. Can you flatten it? Also, there are a few configs in this mkMerge that are not wrapped behind an mkIf.
