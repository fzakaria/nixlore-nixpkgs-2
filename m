From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rio: skip a broken test on aarch64-darwin
Date: Sun, 03 Jul 2022 04:45:02 +0000
Message-ID: <179925.rc912429711@nixpkgs.nixlore.dev>
In-Reply-To: <179925.rc912383896@nixpkgs.nixlore.dev>
References: <179925@nixpkgs.nixlore.dev> <179925.rc912383896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179925#discussion_r912429711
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

I'm not super familiar with the development of `rio` and `unliftio`, but it looks like they are developed in separate repos?

My guess is that posting an additional issue to the `rio` repo, so that we can track when the tests are fixed, would be helpful for us.

Although maybe you're trying to say that these failing `rio` tests would also be fixed as soon at the `unliftio` issue is fixed?  Like, this isn't an issue directly with `rio`, but it is just an effect of `unliftio` being broken?  In which case, could you update the issue so that the maintainers here in Nixpkgs would know that this override for `rio` could be removed as soon as the linked `unliftio` issue has been closed?
