From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Mar 2022 12:10:14 +0000
Message-ID: <160733.rc832098352@nixpkgs.nixlore.dev>
In-Reply-To: <160733.rc832064208@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.rc832064208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r832098352
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
> @@ -1,36 +1,36 @@
> -# Stackage LTS 18.25
> +# Stackage LTS 19.0

We generally don’t guarantee to track a certain stackage version. Our intention is to provide the most modern package set that we can without dropping any "relevant" packages. This means we aspire to track nightly, which actually means less work for us, if we can pull it off. For context it’s important to realize that we support a lot more packages than stackage. We have normally around 7000 packages working, while stackage contains about 2000.

Regarding the current situation: When we opened this PR it was planning to switch to nightly, but then LTS 19 got released and nightly switched to ghc 9.2, so we settled for LTS again.

After this is merged we would indeed like to jump to ghc 9.2 as soon as we can, but I guess it’s unlikely that we can get it done before 22.05. We will evaluate that after the merge.
