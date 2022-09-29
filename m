From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Thu, 29 Sep 2022 14:51:56 +0000
Message-ID: <191618.rc983652856@nixpkgs.nixlore.dev>
In-Reply-To: <191618.patch.6eb58ad94f30@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev> <191618.patch.6eb58ad94f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#discussion_r983652856
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -48,4 +55,210 @@ self: super: {
> [...]
> +  # Tests fail in GHC 9.2
> +  extra = dontCheck super.extra;
> +
> +  # Jailbreaks & Version Updates
> +
> +  aeson = self.aeson_2_1_1_0;
> +  # This `doJailbreak` can be removed once we have doctest v0.20
> +  aeson-diff = assert super.doctest.version == "0.18.2"; doJailbreak super.aeson-diff;

Should this also be `doctest_0_20_broken`?
