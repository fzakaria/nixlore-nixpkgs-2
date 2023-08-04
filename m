From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Fri, 04 Aug 2023 18:42:11 +0000
Message-ID: <246209.rc1284736522@nixpkgs.nixlore.dev>
In-Reply-To: <246209.rc1279896513@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.rc1279896513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1284736522
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "NumCpp";
> +    rev = "Version_${finalAttrs.version}";
> +    hash = "sha256-IAku1bcaMkawZxpQbvxcS6VX07ogw4UGo1DX2Wa8xwU=";
> +  };
> +
> +  nativeBuildInputs = [cmake gtest python3 eigen opencv];
> +
> +  cmakeFlags = ["-DBUILD_ALL=ON"];

Looks like this should actually be `finalAttrs.finalPackage.doCheck` so that it automatically disables itself when cross-compiling.
