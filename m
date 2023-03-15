From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 13:02:55 +0000
Message-ID: <220894.c1469970221@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1469970221
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at some point, the ocamlPackages_latest set becomes usable (i.e, free of build failures) and the ocamlPackages set is updated

@vbgl How do you (or whoever did it last time) figure this out without Hydra? For me these builds take long enough that I have to put my laptops in my living room due to the fan noise and kick off the builds before I go to bed. Are maintainers supposed to do this on a continuous basis?

> Currently, the ocamlPackages_latest set is not yet “usable” (those who want to use it definitely can, but they ask for it explicitly). It seems complete waste to ask Hydra to (attempt to) build it.

82% of packages build with OCaml 5.0 - that seems not so bad that a new user would be precluded from using it, especially if they need multicore for their use case. And having the latest version available in Hydra would leave a positive impression on new users because package managers are judged on installation speed and package freshness.

I'm also considering what makes things easier for us package maintainers. We will frequently have a situation where our Nix default `ocaml` interpreter lags behind the latest OCaml and we are working to get it up to speed.

Specifically I propose the following:
- Always maintain a Hydra build for latest OCaml set
- If ocamlPackages set is behind latest, maintain a build for that too
- Provide aliases to those package sets, referring to them by their version as is done in this PR
- When ocamlPackages set is behind latest, maintainers look at Hydra - when we reach a high enough successful build percentage (and the important package builds succeed), upgrade to latest

This seems to be what is done for the Nix Python packages already.
