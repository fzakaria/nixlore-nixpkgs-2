From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Tue, 27 Dec 2022 17:21:19 +0000
Message-ID: <207567.rc1057806137@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1057806137
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,152 @@
> [...]
> +      type = types.package;
> +      default = pkgs.photoprism;
> +      defaultText = literalExpression "pkgs.photoprism";
> +      description = lib.mdDoc "The Photoprism package to use.";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.attrs;

not great. `attrsOf str` is a common type for env dicts, but since you toString everything you could expand that to `attrsOf (either str number)` (adding bool and lists would like not have the intended effect. maybe `attrsOf str` is the best option here)
