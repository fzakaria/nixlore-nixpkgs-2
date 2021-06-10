From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Thu, 10 Jun 2021 13:02:40 +0000
Message-ID: <126289.rc649161068@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.fedd7cd69016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r649161068
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -210,5 +247,33 @@ in
>              ln --symbolic $wrapperDir ${wrapperDir}
>            fi
>          '';
> +
> +    ###### wrappers consistency checks
> +    system.extraDependencies = lib.singleton (pkgs.runCommandNoCCLocal

This seems to be the best way to attach a build time check, inspired by the udev module.
