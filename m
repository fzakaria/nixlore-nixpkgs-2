From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/haskell/test-configuration.nix: usability improvements
Date: Wed, 15 Dec 2021 16:22:48 +0000
Message-ID: <150822.rc769784766@nixpkgs.nixlore.dev>
In-Reply-To: <150822.rc769754095@nixpkgs.nixlore.dev>
References: <150822@nixpkgs.nixlore.dev> <150822.rc769754095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150822#discussion_r769784766
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/test-configurations.nix b/maintainers/scripts/haskell/test-configurations.nix
> @@ -96,12 +96,22 @@ let
> [...]
> +  availableHaskellPackages = builtins.listToAttrs (
> +    builtins.map (attr: lib.nameValuePair attr null) (
> +      builtins.attrNames pkgs.haskellPackages
> +    )
> +  );
> +
> +  # evaluate a configuration and only return the attributes changed by it,
> +  # pass availableHaskellPackages as super in case insectAttrs is used

🐝
