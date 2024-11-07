From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr: init at 2.0.0.548 + nixos/whisparr: initial commit
Date: Thu, 07 Nov 2024 16:37:46 +0000
Message-ID: <244172.rc1833002229@nixpkgs.nixlore.dev>
In-Reply-To: <244172.patch.d6d7fe94d446@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev> <244172.patch.d6d7fe94d446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172#discussion_r1833002229
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/whisparr.nix b/nixos/modules/services/misc/whisparr.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +      package = mkOption {
> +        description = "Whisparr package to use";
> +        default = pkgs.whisparr;
> +        defaultText = literalExpression "pkgs.whisparr";
> +        example = literalExpression "pkgs.whisparr";
> +        type = types.package;
> +      };

```suggestion
      package = mkPackageOption pkgs "whisparr" { };
```
