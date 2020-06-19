From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 02:48:52 +0000
Message-ID: <90260.rc442602933@nixpkgs.nixlore.dev>
In-Reply-To: <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev> <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#discussion_r442602933
X-GitHub-Login: cdepillabout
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

Another couple possibilities:

- Bug upstream to release `chrome-test-utils` to Hackage.  (It is frustrating when people release libraries to Hackage that have dependencies that aren't on Hackage.  It is also somewhat frustrating that Hackage allows this.)

- Send a PR to `cabal2nix` teaching it about this special case for `reflex-dom-core`, where tests shouldn't be run, and it shouldn't be marked broken.  (Although I don't know if this will work well, since there could be multiple reasons for it to be marked broken.)
