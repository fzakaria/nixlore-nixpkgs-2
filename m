From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody-filer: init at unstable-2021-05-24
Date: Sat, 08 Jan 2022 12:56:29 +0000
Message-ID: <153986.rc780666680@nixpkgs.nixlore.dev>
In-Reply-To: <153986.patch.8956803ade4f@nixpkgs.nixlore.dev>
References: <153986@nixpkgs.nixlore.dev> <153986.patch.8956803ade4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153986#discussion_r780666680
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
> @@ -0,0 +1,63 @@
> [...]
> +      enable = mkEnableOption "Prosody Filer XMPP upload file server";
> +
> +      settings = mkOption {
> +        description = "Configuration for Prosody Filer.";
> +
> +        type = types.submodule {
> +          freeformType = settingsFormat.type;
> +        };

is the extra submodule necessary here? `formats.toml` already produces an `attrsOf toml` type, we think it should work without wrapping it in a submodule
