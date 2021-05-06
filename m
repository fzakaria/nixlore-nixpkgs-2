From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 14:53:53 +0000
Message-ID: <121839.rc627494988@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627341614@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627341614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627494988
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> +let
> +  nixpkgs = import ../../..;
> +  inherit (nixpkgs {}) pkgs lib;

Trying to prevent false positives seems really finnicky to me and I am afraid of overlooking something. I prefer sticking with the diff solution from above. It doesn‘t run terribly long and is conceptually simpler.
Note that I think that the code as it is does not have false positives caused by allowUnfree e.g. I think.

Different platforms is a huge issue. I guess the output of this script actually depends on the platform we run this on. I guess in principle we could run this script for the whole matrix allowX and targetPlatform. But I wouldn‘t be sure what to do with the information. A very fine granular config file?
