From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 10:12:09 +0000
Message-ID: <90260.rc442754255@nixpkgs.nixlore.dev>
In-Reply-To: <90260.rc442602933@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev> <90260.rc442602933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#discussion_r442754255
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1490,4 +1489,41 @@ self: super: {
> [...]
> +      substituteInPlace reflex.cabal --replace "these >=1 && <1.1" "these -any"
> +      substituteInPlace reflex.cabal --replace "dependent-sum >=0.6 && <0.7" "dependent-sum -any"
> +    '';
> +  })));
> +
> +  # Fixed bounds in upstream PR https://github.com/reflex-frp/reflex-dom/pull/388
> +  # Tests disabled and broken overrided needed because of missing lib chrome-test-utils.
> +  reflex-dom-core = unmarkBroken (dontCheck (doJailbreak (overrideCabal (super.reflex-dom-core.override {

I am bugging upstream about it. Do you consider this a merge blocker in between?
Special casing this in cabal2nix sounds very ugly to me.
