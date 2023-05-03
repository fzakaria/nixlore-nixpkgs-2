From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Wed, 03 May 2023 11:49:37 +0000
Message-ID: <228965.c1532888856@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965#issuecomment-1532888856
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, 3 May 2023, maralorn wrote:

>       Builder tries to build fresh release of comfort-glpk-0.0.1 from Hackage, but it cannot
>       find utility-ht-0.0.17. However, it is already released on Hackage:
>       https://hackage.haskell.org/package/utility-ht-0.0.17
> 
> There is a utility-ht_0_0_17 attribute. So we need to override the input 
> of comfort-glpk to use that one.

Why is the new version of comfort-glpk used automatically, but not the new 
version of utility-ht? I like to understand this inconsistency, because it 
means that for every fix I release to Hackage I have to add a temporary 
exception to configuration-common.nix.
