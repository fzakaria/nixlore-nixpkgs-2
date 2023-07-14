From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 14:17:09 +0000
Message-ID: <240387.rc1263791221@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263791221
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -148,35 +130,20 @@ in {
> [...]
> -
>    # https://github.com/sjakobi/bsb-http-chunked/issues/38
>    bsb-http-chunked = dontCheck super.bsb-http-chunked;
>  
> -  # need bytestring >= 0.11 which is only bundled with GHC >= 9.2
> -  regex-rure = doDistribute (markUnbroken super.regex-rure);
> -  jacinda = doDistribute super.jacinda;
>    some = doJailbreak super.some;

Shouldn't be needed as stackage.yaml has v1.0.4.1 which allows base-4.17
