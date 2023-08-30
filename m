From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 09:37:13 +0000
Message-ID: <252308.rc1309988075@nixpkgs.nixlore.dev>
In-Reply-To: <252308.patch.6db249d73a91@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev> <252308.patch.6db249d73a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308#discussion_r1309988075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -11,6 +11,28 @@ let
> [...]
> +        map (name: "-e '/^${name} .*/d'") (builtins.attrNames cfg.services);
> +    in ''
> +      cat << EOF > $out
> +      ${overrides}
> +      EOF
> +      sed \
> +        ${toString deletions} \
> +        < ${pkgs.iana-etc}/etc/services \

Would be nice if this would be taken from a package option.
