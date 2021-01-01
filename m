From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gnutls: fix build on darwin
Date: Fri, 01 Jan 2021 09:29:56 +0000
Message-ID: <108087.rc550750587@nixpkgs.nixlore.dev>
In-Reply-To: <108087.rc550748956@nixpkgs.nixlore.dev>
References: <108087@nixpkgs.nixlore.dev> <108087.rc550748956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108087#discussion_r550750587
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13352,6 +13352,7 @@ in
>    gnutls = callPackage ../development/libraries/gnutls/default.nix {
>      inherit (darwin.apple_sdk.frameworks) Security;
>      util-linux = util-linuxMinimal; # break the cyclic dependency
> +    autoconf = autoconf269;

All the other pins in all-packages use `autoconf = autoconf269;`, is that going to cause problems? I see that autoreconfHook is made to use buildPackages but not so for autoconf itself
