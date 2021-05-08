From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Frames-streamly: fix build
Date: Sat, 08 May 2021 20:20:48 +0000
Message-ID: <122227.rc628792255@nixpkgs.nixlore.dev>
In-Reply-To: <122227.patch.dea507675c4d@nixpkgs.nixlore.dev>
References: <122227@nixpkgs.nixlore.dev> <122227.patch.dea507675c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122227#discussion_r628792255
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1901,4 +1901,13 @@ self: super: {
> 
>    phonetic-languages-phonetics-basics = appendPatch super.phonetic-languages-phonetics-basics ./patches/phonetic-languages-phonetics-basics-haddock.patch;
> 
> +  Frames-streamly = overrideCabal (super.Frames-streamly.override { relude = super.relude_1_0_0_1; }) (drv: {
> +    # https://github.com/adamConnerSax/Frames-streamly/issues/1
> +    patchPhase = ''
> +cat > example_data/acs100k.csv <<EOT

I'd prefer to use `overrideSrc` and just fetch the source from github instead of using the sdist from hackage.
