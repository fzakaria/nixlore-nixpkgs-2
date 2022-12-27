From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Tue, 27 Dec 2022 17:21:06 +0000
Message-ID: <207567.rc1057806052@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1057806052
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,152 @@
> [...]
> +    };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.photoprism;
> +      defaultText = literalExpression "pkgs.photoprism";
> +      description = lib.mdDoc "The Photoprism package to use.";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "photoprism" {};
```
