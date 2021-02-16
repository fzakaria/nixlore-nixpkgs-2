From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 13:42:06 +0000
Message-ID: <112322.rc576830852@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576830852
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +    services.step-ca = {
> +      enable = lib.mkEnableOption "the smallstep certificate authority server";
> +      openFirewall = lib.mkEnableOption "opening the certificate authority server port";
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = with lib.types; attrsOf anything;
> +
> +          options.address = lib.mkOption {

The `address` and `port` option should be moved out of `settings`, since they're a NixOS configuration rather than a step-ca one.
