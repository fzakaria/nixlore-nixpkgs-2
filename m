From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 10 Nov 2022 14:09:21 +0000
Message-ID: <199363.c1310334050@nixpkgs.nixlore.dev>
In-Reply-To: <199363@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#issuecomment-1310334050
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I got a bit carried away... see commits.

### Notes

- This PR changes the format of `options.json` (declarations can now be {path, url} instead of strings), which breaks nixos-search. This should be fixed **before** merging.
  Users of `optionAttrSetToDocList` should not get too broken (e.g. the home-manager manual still looks fine).
- After merging, the [release wiki](https://github.com/NixOS/release-wiki) should be updated to mention `lib.trivial.manualRevision`.
- After merging, morph can undo most of https://github.com/DBCDK/morph/pull/108 and instead set `documentation.nixos.extraModuleSources = [ { name = "morph"; prefix = ../.; urlFor = m: ...; }]`. cc @bb010g
- https://github.com/NixOS/nix/pull/6530#issuecomment-1309963199 will break `lazy-options.json` because we now filter the nixpkgs source based on relative paths.
- An alternative to the `moduleSources` argument would be to add a `_module.sources` option so that modules can define their own sources. ~This could work either by also passing `config` to `optionsToDocTemplate`, or by making a `modulesToDocTemplate` wrapper which calls `evalModules`.~ I haven't thought this through, just throwing ideas around.
- I removed all the special logic for nixops since it wasn't used anymore.
