From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rio: skip a broken test on aarch64-darwin
Date: Mon, 04 Jul 2022 05:43:39 +0000
Message-ID: <179925.rc912643124@nixpkgs.nixlore.dev>
In-Reply-To: <179925.rc912383896@nixpkgs.nixlore.dev>
References: <179925@nixpkgs.nixlore.dev> <179925.rc912383896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179925#discussion_r912643124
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

Great, very easy to understand now!
