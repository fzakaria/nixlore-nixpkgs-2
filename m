From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer scripts: init check-hydra-by-maintainer.nix
Date: Mon, 26 Oct 2020 07:51:18 +0000
Message-ID: <101741.r516529192@nixpkgs.nixlore.dev>
In-Reply-To: <101741@nixpkgs.nixlore.dev>
References: <101741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101741#pullrequestreview-516529192
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tried it on myself, it was a bit slow probably due to hydra rate limiting requests. Looks like the `packagesWith` function is copied from `maintainers/scripts/build.nix`, perhaps eventually we could have some standard library for querying package metadata.
```
$ nix-shell maintainers/scripts/check-hydra-by-maintainer.nix --argstr maintainer siraben         
nix-shell -p hydra-check --run hydra-check cyclone-scheme knightos-kcc knightos-kimg knightos-kpack knightos-mkrom knightos-mktiupgrade knightos-patchrom knightos-scas knightos-z80e miranda mozwire python37Packages.swspotify python38Packages.swspotify swaglyrics the-powder-toy tilem
Build Status for nixpkgs.cyclone-scheme.x86_64-linux on unstable
✔ cyclone-0.21 from 2020-10-17 - https://hydra.nixos.org/build/128626648
Build Status for nixpkgs.knightos-kcc.x86_64-linux on unstable
✔ kcc-4.0.0 from 2020-10-17 - https://hydra.nixos.org/build/128637613
Build Status for nixpkgs.knightos-kimg.x86_64-linux on unstable
✔ kimg-0.3.0 from 2020-10-25 - https://hydra.nixos.org/build/129096700
Build Status for nixpkgs.knightos-kpack.x86_64-linux on unstable
✔ kpack-1.1.0 from 2020-10-17 - https://hydra.nixos.org/build/128629769
Build Status for nixpkgs.knightos-mkrom.x86_64-linux on unstable
✔ mkrom-1.0.2 from 2020-10-25 - https://hydra.nixos.org/build/129096239
Build Status for nixpkgs.knightos-mktiupgrade.x86_64-linux on unstable
✔ mktiupgrade-1.1.6 from 2020-10-25 - https://hydra.nixos.org/build/129096997
Build Status for nixpkgs.knightos-patchrom.x86_64-linux on unstable
✔ patchrom-1.1.3 from 2020-10-18 - https://hydra.nixos.org/build/128639452
Build Status for nixpkgs.knightos-scas.x86_64-linux on unstable
✔ scas-0.4.6 from 2020-10-17 - https://hydra.nixos.org/build/128617802
Build Status for nixpkgs.knightos-z80e.x86_64-linux on unstable
✔ z80e-0.5.0 from 2020-10-18 - https://hydra.nixos.org/build/128679490
Build Status for nixpkgs.miranda.x86_64-linux on unstable
✔ miranda-2.066 from 2020-10-18 - https://hydra.nixos.org/build/128625636
Build Status for nixpkgs.mozwire.x86_64-linux on unstable
✔ MozWire-0.5.2 from 2020-10-17 - https://hydra.nixos.org/build/128618575
Build Status for nixpkgs.python37Packages.swspotify.x86_64-linux on unstable
✔ python3.7-SwSpotify-1.2.1 from 2020-10-18 - https://hydra.nixos.org/build/128632961
Build Status for nixpkgs.python38Packages.swspotify.x86_64-linux on unstable
✔ python3.8-SwSpotify-1.2.1 from 2020-10-18 - https://hydra.nixos.org/build/128615712
Build Status for nixpkgs.swaglyrics.x86_64-linux on unstable
✔ swaglyrics-1.2.2 from 2020-10-18 - https://hydra.nixos.org/build/128622615
Build Status for nixpkgs.the-powder-toy.x86_64-linux on unstable
✔ the-powder-toy-95.0 from 2020-10-17 - https://hydra.nixos.org/build/128624368
Build Status for nixpkgs.tilem.x86_64-linux on unstable
✔ tilem-2.0 from 2020-10-22 - https://hydra.nixos.org/build/128854301
...
```

Reviewed-by: siraben <siraben@users.noreply.github.com>
