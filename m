From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest 0.20.1 is unbroken
Date: Tue, 18 Oct 2022 20:23:58 +0000
Message-ID: <196627.rc998676229@nixpkgs.nixlore.dev>
In-Reply-To: <196627.patch.0b47d3316cb5@nixpkgs.nixlore.dev>
References: <196627@nixpkgs.nixlore.dev> <196627.patch.0b47d3316cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196627#discussion_r998676229
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -82,21 +81,10 @@ in {
> [...]
> -  network-byte-order = doctest_0_20_broken super.network-byte-order;
> -  co-log-core = doctest_0_20_broken (doJailbreak super.co-log-core);
> -  xml-conduit = doctest_0_20_broken (dontCheck super.xml-conduit);
> -  validation-selective = doctest_0_20_broken (dontCheck super.validation-selective);
> +  doctest = super.doctest;
> +  co-log-core = doJailbreak super.co-log-core;
> +  xml-conduit = dontCheck super.xml-conduit;
> +  validation-selective = dontCheck super.validation-selective;

These `dontCheck`s were added to avoid depending on doctest, now that it is unbroken we should reenable tests and check if they can now be executed properly.
