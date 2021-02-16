From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 14:28:00 +0000
Message-ID: <112322.rc576863503@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576831995@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576831995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576863503
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +        type = lib.types.submodule {
> +          freeformType = with lib.types; attrsOf anything;
> +
> +          options.address = lib.mkOption {
> +            type = lib.types.str;
> +            default = "127.0.0.1";
> +            example = "0.0.0.0";
> +            description = "The address (and port but see <literal>port</literal> option for more details) the certificate authority should listen at.";

The default should be `null` as well, assuming that it's moved out of `cfg.settings`.
