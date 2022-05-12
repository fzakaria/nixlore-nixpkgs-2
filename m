From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Thu, 12 May 2022 13:03:17 +0000
Message-ID: <172366.rc871354066@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r871354066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -71,7 +71,13 @@ with pkgs;
> [...]
> -  makeWrapper = callPackage ./make-wrapper {};
> +  makeWrapper = callPackage ./make-wrapper { };
> +  makeBinaryWrapper = callPackage ./make-binary-wrapper {
> +    makeBinaryWrapper = pkgs.makeBinaryWrapper.override {
> +      sanitizers = pkgs.lib.optionals (! (pkgs.stdenv.isDarwin && pkgs.stdenv.isAarch64))
> +        [ "undefined" "address" ];
> +    };
> +  };

Can we add a short comment why we want this?
