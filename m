From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rio: skip a broken test on aarch64-darwin
Date: Sun, 03 Jul 2022 19:30:22 +0000
Message-ID: <179925.rc912528195@nixpkgs.nixlore.dev>
In-Reply-To: <179925.rc912383896@nixpkgs.nixlore.dev>
References: <179925@nixpkgs.nixlore.dev> <179925.rc912383896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179925#discussion_r912528195
X-GitHub-Login: andrew-d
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

@cdepillabout - Yes, sorry, should have been more clear. These failing `rio` tests will be fixed as soon as the `unliftio` tests are fixed; the issue is with `unliftio`, and `rio` just calls into the functions with an issue. I updated the comment here; is that better?
