From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Tue, 22 Dec 2020 23:46:31 +0000
Message-ID: <107395.rc547560767@nixpkgs.nixlore.dev>
In-Reply-To: <107395.patch.96376c6a8c1b@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev> <107395.patch.96376c6a8c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#discussion_r547560767
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1541,4 +1541,15 @@ self: super: {
> [...]
> +  apecs-physics =
> +    let
> +      sysDeps = pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.ApplicationServices;
> +    in addPkgconfigDepends (appendPatch super.apecs-physics (pkgs.fetchpatch {
> +      url = "https://github.com/jonascarpay/apecs/pull/77/commits/24975a4e689fb9920168bbbcb451d8fb8a16abdb.patch";
> +      sha256 = "0w7ivv9wgrkba9psbc4920y0apg5cpyz9fwwzizfgqhy0gz6ss7y";
> +      stripLen = 1;
> +    })) sysDeps;

Ping @jonascarpay.

Does this change look okay to you, or does it make more sense just to wait for you to release a new version of `apecs-physics` to Hackage?
