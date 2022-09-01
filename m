From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 01 Sep 2022 22:38:24 +0000
Message-ID: <129426.rc961155292@nixpkgs.nixlore.dev>
In-Reply-To: <129426.patch.7ee3b40c6504@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.patch.7ee3b40c6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r961155292
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vault/keys.nix b/nixos/modules/security/vault/keys.nix
> @@ -0,0 +1,420 @@
> [...]
> +      default = { };
> +      type = types.attrsOf keyType;
> +      description = "Attributes of vault keys to deploy.";
> +    };
> +
> +    reflection.vault-keys = mkOption {
> +      default = finalKeys;
> +      type = types.attrs;

`types.attrs` is deprecated: `types.attrsOf types.anything` is the replacement, I believe.
If the value is a script, we could do `types.attrsOf (types.oneOf [ types.package types.path ])` I think?
