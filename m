From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodiPackages: make the package set extensible
Date: Sat, 12 Jun 2021 15:15:02 +0000
Message-ID: <126675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126675
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With this change we gain the ability to create a kodiPackages set for a
given kodi instance that can be extended in user configurations.

Downstream consumers can now declare an overlay to add another package
(or change a dependency like so):
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      kodiPackages = super.kodiPackages.extend (kself: ksuper: {
      	somePackage = ksuper.override {
          someFeatureFlag = true;
	};
      });
    })
  ];
}
```
The `kodePackages` attribute is equivalent to the previous package set
for the kodi package. The other package sets for kodi did previosly
exist but weren't accessible to users. They only ever surfaced through
the `withPackages` function.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (aarch64-linux)
- [x] Tested a kodi-wayland with the `pvr-iptvsimple` plugin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126675
base-commit: 06cc4174d918255a351aa52063d7a03be289124e
