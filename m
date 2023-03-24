From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 02:15:36 +0000
Message-ID: <216642.rc1147051418@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147051418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -74,14 +74,61 @@ let
> [...]
> +    };
> +    i2cp.leaseSetPrivKey = mkOption {
> +      type = with types; nullOr str;
> +      description = lib.mdDoc "Decryption key for encrypted LeaseSet in base64. PSK or private DH.";
> +      default = null;
> +    };
> +    i2cp.leaseSetAuthType = mkOption {
> +      type = with types; nullOr int;

This for be an enum
