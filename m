From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:36:34 +0000
Message-ID: <121406.rc685974819@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685974819
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +    users.users.${cfg.user} = lib.mapAttrs (name: lib.mkDefault) {
> +      description = "DAViCal daemon user";
> +      group = cfg.group;
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) {
> +    };

And similarly to above:
```suggestion
    users.groups = lib.optionalAttrs (cfg.group == "davical") {
      davical = {};
    }
```
