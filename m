From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Sat, 08 Aug 2020 02:10:12 +0000
Message-ID: <93469.rc467348797@nixpkgs.nixlore.dev>
In-Reply-To: <93469.patch.ac3de2a6c7f1@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev> <93469.patch.ac3de2a6c7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#discussion_r467348797
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1452,4 +1452,24 @@ self: super: {
> [...]
> +    # We need to use the git tag, as hackage tarball doesn't contain files necessary for checks:
> +    # https://github.com/danfran/hcoord/issues/9
> +    src = pkgs.fetchFromGitHub {
> +      owner = "danfran";
> +      repo = drv.pname;
> +      rev = "v1.0.0.0";
> +      sha256 = "16a7q2nz0k0z96yyyc9s5pblxaznb9mqj94k8md2a51f36f1vaw4";
> +    };

It would probably be easier to just mark this package as `dontCheck`, rather than overriding the upstream source.

The problem with overriding the upstream source is that we will have to remember to undo it at some point.  If we don't undo it, we will continue getting the old version.
