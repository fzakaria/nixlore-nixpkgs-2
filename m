From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.hpack-dhall
Date: Sat, 10 Oct 2020 22:26:12 +0000
Message-ID: <99926.rc502838838@nixpkgs.nixlore.dev>
In-Reply-To: <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
References: <99926@nixpkgs.nixlore.dev> <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99926#discussion_r502838838
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1490,8 +1498,7 @@ self: super: {
>      ghc-exactprint = dontCheck super.ghc-exactprint_0_6_3_2;
>    };
>    in {
> -    # jailbreaking for hie-bios 0.7.0 (upstream PR: https://github.com/haskell/haskell-language-server/pull/357)
> -    haskell-language-server = dontCheck (doJailbreak (super.haskell-language-server.overrideScope hlsScopeOverride));
> +    haskell-language-server = dontCheck (super.haskell-language-server.overrideScope hlsScopeOverride);

I guess this will go away, when you rebase on haskell-updates.
