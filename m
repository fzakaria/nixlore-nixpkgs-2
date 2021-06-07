From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Replace the old `geoip-updater` module
Date: Mon, 07 Jun 2021 07:24:43 +0000
Message-ID: <121145.rc646333124@nixpkgs.nixlore.dev>
In-Reply-To: <121145.rc646172278@nixpkgs.nixlore.dev>
References: <121145@nixpkgs.nixlore.dev> <121145.rc646172278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121145#discussion_r646333124
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,145 @@
> [...]
> +                  else if true  ==   v then "1"
> +                  else if false ==   v then "0"
> +                  else if isList     v then lib.concatMapStringsSep " " mkValueString v
> +                  else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
> +              };
> +            };
> +
> +            geoipupdateConf = pkgs.writeText "discourse.conf" (geoipupdateKeyValue cfg.settings);

Oops! I'll fix that in a follow-up.
