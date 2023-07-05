From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:24:41 +0000
Message-ID: <201562.rc1253277929@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054990774@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054990774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253277929
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
> @@ -0,0 +1,61 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  testScript = { nodes, ... }:
> +    let
> +      cfg = nodes.machine.config.services.osquery;
> +      flags = import ../modules/services/monitoring/osquery/flags.nix { inherit cfg lib pkgs; };

I don't think users need this information. 
At least, i'm able to use the osqueryi binary without any additional configurations or cli options.
