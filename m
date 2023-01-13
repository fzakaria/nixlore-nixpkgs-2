From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 11:32:59 +0000
Message-ID: <210469.rc1069293407@nixpkgs.nixlore.dev>
In-Reply-To: <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069293407
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,103 @@
> [...]
> +    };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.gmrender-resurrect;
> +      defaultText = "pkgs.gmrender-resurrect";
> +      description = "Set version of gmediarender package to use.";
> +    };

```suggestion
    package = mkPackageOptionMD pkgs "gmediarender" {
      default = "gmrender-resurrect";
    };
```
