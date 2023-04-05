From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: Introduce overrides
Date: Wed, 05 Apr 2023 20:16:23 +0000
Message-ID: <224845.rc1158968199@nixpkgs.nixlore.dev>
In-Reply-To: <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
References: <224845@nixpkgs.nixlore.dev> <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224845#discussion_r1158968199
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -1,2 +1,51 @@
> [...]
> +  addToBuildInputs = pkg: old: {
> +    buildInputs = (old.buildInputs or [ ])
> +      ++ (if lib.isList pkg then pkg else [ pkg ]);
> +  };
> +  addToBuildInputsWithPkgConfig = pkg: old:
> +    (addToBuildInputs pkg old) // {
> +      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
> +    };

Can we break this down into `pkg: old: addPkgConfig (addToBuildInputs pkg old)`?
