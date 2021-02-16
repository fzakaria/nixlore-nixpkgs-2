From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 18:40:43 +0000
Message-ID: <112322.rc577052421@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576830852@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576830852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577052421
X-GitHub-Login: mohe2015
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

`address` would also be a step-ca option. But I think the easiest way is probably to just move both out of `settings` and unconditionally override `settings.address` with `address`:`port`. Was that what you meant? (This would mean both these options are required)
