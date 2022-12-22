From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:11:09 +0000
Message-ID: <201562.rc1054990774@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.8dff9f64ecb3@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.8dff9f64ecb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054990774
X-GitHub-Login: RaitoBezarius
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

are users supposed to need this information? if so, I think it would be relevant to either:

- put it in `/etc/osquery/flags.conf` or something like this as a symlink
- wrap `osqueryi` to provide it automatically akin to what we do with other services
