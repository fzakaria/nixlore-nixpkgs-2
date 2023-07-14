From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 14:05:24 +0000
Message-ID: <240387.rc1263778439@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263778439
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -94,12 +90,8 @@ in {
>    parallel = doJailbreak super.parallel;
>    path = doJailbreak super.path;
>    polyparse = overrideCabal (drv: { postPatch = "sed -i -e 's, <0.11, <0.12,' polyparse.cabal"; }) (doJailbreak super.polyparse);
> -  primitive = dontCheck (doJailbreak self.primitive_0_7_4_0);
>    regex-posix = doJailbreak super.regex-posix;
> -  resolv = doJailbreak super.resolv;
>    singleton-bool = doJailbreak super.singleton-bool;

`stackage.yaml` has v0.1.6 which allows base-4.17 (GHC 9.4). So this shouldn't be needed.
