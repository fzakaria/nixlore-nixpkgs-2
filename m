From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Mon, 29 Aug 2022 06:05:47 +0000
Message-ID: <188766.rc956924555@nixpkgs.nixlore.dev>
In-Reply-To: <188766.patch.49e6d1b81329@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev> <188766.patch.49e6d1b81329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#discussion_r956924555
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/coq/overrideCoqDerivation/default.nix b/pkgs/test/coq/overrideCoqDerivation/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # mkCoqDerivation.
> +  overriddenQuickChick =
> +    coqPackages.lib.overrideCoqDerivation
> +      {
> +        defaultVersion = "9999";
> +        release."9999".sha256 = lib.fakeSha256;
> +      }
> +      coqPackages.QuickChick;

Here's an example of using `overrideCoqDerivation`.  You can see that with this new function, end users would easily be able to override arguments to `mkCoqDerivation` that _aren't_ exposed from the Coq libraries themselves.

This `overrideCoqDerivation` function is very similar to the `overrideCabal` function from the Haskell package set.
