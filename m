From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.happy_1_19_12: Disable tests
Date: Wed, 22 Dec 2021 19:02:55 +0000
Message-ID: <151798.rc774104844@nixpkgs.nixlore.dev>
In-Reply-To: <151798.patch.fa0647f92950@nixpkgs.nixlore.dev>
References: <151798@nixpkgs.nixlore.dev> <151798.patch.fa0647f92950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151798#discussion_r774104844
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -36,6 +36,7 @@ self: super: {
>  
>    # Similar to https://ghc.haskell.org/trac/ghc/ticket/13062
>    happy = dontCheck super.happy;
> +  happy_1_19_12 = dontCheck super.happy_1_19_12;

can you wrap this in `doDistribute`? Then we'll get binary cache for this as well.
