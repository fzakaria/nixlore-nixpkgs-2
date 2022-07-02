From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rio: skip a broken test on aarch64-darwin
Date: Sat, 02 Jul 2022 17:31:13 +0000
Message-ID: <179925.rc912383896@nixpkgs.nixlore.dev>
In-Reply-To: <179925.patch.3f4d5f2cf879@nixpkgs.nixlore.dev>
References: <179925@nixpkgs.nixlore.dev> <179925.patch.3f4d5f2cf879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179925#discussion_r912383896
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -281,7 +281,12 @@ self: super: ({
> [...]
>    unliftio = dontCheck super.unliftio;
> -
> +  # same as above, but called from rio; 'xit' skips a test
> +  rio = overrideCabal (drv: {
> +    preConfigure = ''
> +      sed -i 's/\bit /xit /g' test/RIO/FileSpec.hs
> +    '';
> +  }) super.rio;

Could you report this upstream and put a link to the github issue here so we have some way of tracking when this is fixed?
