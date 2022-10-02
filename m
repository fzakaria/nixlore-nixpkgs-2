From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Sun, 02 Oct 2022 11:26:29 +0000
Message-ID: <191618.rc985223847@nixpkgs.nixlore.dev>
In-Reply-To: <191618.rc983652856@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev> <191618.rc983652856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#discussion_r985223847
X-GitHub-Login: sternenseemann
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

Done.
