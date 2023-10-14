From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 14 Oct 2023 12:40:22 +0000
Message-ID: <260962.rc1359371993@nixpkgs.nixlore.dev>
In-Reply-To: <260962.rc1359291391@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.rc1359291391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359371993
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,193 @@
> [...]
> +          type = bool;
> +        };
> +        username = mkOption {
> +          default = null;
> +          description = mdDoc "Username for this DDNS provider.";
> +          type = nullOr str;
> +        };
> +        password = mkOption {

Yes, a couple of useful ideas in that useful module – thanks for pointing it out!

As for protecting your credentials, the "nix-y" way would to be something like
```nix
  services.inadyn = {
    enable = true;
    settings = {
      custom."namecheap" = {
        include     = ./auth.txt;
        ddns-server = "dynamicdns.park-your-domain.com";
        ddns-path   = "/update?domain=%u&password=%p&host=%h&ip=%i";
        hostname    = [ "@" "*" ];
      };
    };
  };
```

where `auth.txt` contains your user/password (and any other options that would usually belong in a custom/provider block, e.g.:
```
user = "USERNAME"
password = "PASSWORD"
```

Note that this is functionality built-in to inadyn, not custom logic for this module.

You can also, of course, just use `configFile`.
