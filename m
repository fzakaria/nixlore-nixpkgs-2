From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 24 Aug 2023 13:16:59 +0000
Message-ID: <251162.rc1304307577@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1304307577
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
> @@ -0,0 +1,48 @@
> [...]
> +      default = "info";
> +      description = mdDoc "Logging verbosity";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.seatd ];
> +    users.groups.seat = {};

```suggestion
    users.groups.seat = mkIf (cfg.group == "seat") {};
```
