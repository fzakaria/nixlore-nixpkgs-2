From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Wed, 18 Oct 2023 16:11:51 +0000
Message-ID: <258558.rc1364148619@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1348751723@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1348751723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1364148619
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,214 @@
> [...]
> +      default = "${cfg.bindIP}:${toString cfg.port}";
> +    };
> +
> +    package = mkOption {
> +      internal = true;
> +      type = types.package;
> +      default = pkgs.c2FmZQ;
> +    };

True, but other services commonly expose this, just in case you need to override the package definition, or use the version in `nixos-unstable`.

This is possible, but i'd prefer to remove the `internal = true;`

```suggestion
    package = mkPackageOptionMD pkgs "c2FmZQ" { internal = true; };
```
