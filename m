From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 00:55:50 +0000
Message-ID: <235226.rc1320445656@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259903466@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259903466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1320445656
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-Ng1ylqL9fBRJP5hATv9FzJTqqSIFEUN0At1DJ3V2FM4=";
> +  };
> +
> +  patches = [
> +    ./remove-conan.patch
> +    ./fix-imported-targets.patch
> +  ] ++ lib.optionals (lib.versionOlder cudaPackages.cudatoolkit.version "11.8") [

Yes, we need this condition.
