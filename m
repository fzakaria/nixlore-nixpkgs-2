From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Tue, 23 May 2023 19:16:00 +0000
Message-ID: <233619.rc1202878808@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.22e51aae0552@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.22e51aae0552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1202878808
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/legit.nix b/nixos/modules/services/networking/legit.nix
> @@ -0,0 +1,187 @@
> [...]
> +    enable = mkEnableOption (mdDoc "legit git web frontend");
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.legit-web;
> +      defaultText = literalExpression "pkgs.legit-web";
> +      description = mdDoc "legit package to use.";
> +    };

```suggestion
    package = mkPackageOptionMD pkgs "legit-web" { };
```
