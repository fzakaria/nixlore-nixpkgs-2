From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Sat, 27 Nov 2021 05:05:34 +0000
Message-ID: <147567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Greatly improve ease-of-use for developing nix derivations on macOS, particularly with regards to desktop applications packaged in the typical conventions expected for non-store installation. This is intended to be an "easy path" that's as simple and minimal as possible - if someone wants to get fancy and deal with a nonstandard or more complex application, that is outside the scope of this.

This is intended to get used by as many packages as possible to rapidly increase the number of native macOS applications available under nix, perhaps even by nix newbies, so please be as critical as possible. Once merged, the interface and behavior should remain as static as possible, as later changes could require multiple packages to be refactored.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Example of usage
```
{ config, darwin }:

let
  systemLocale = config.i18n.defaultLocale or "en-US";
in
darwin.installApplication rec {
  pname = "Firefox";
  version = "94.0.2";

  url = "https://download-installer.cdn.mozilla.net/pub/firefox/releases/${version}/mac/${systemLocale}/Firefox%20${version}.dmg";
  sha256 = "Ud5k8HjzHgZOG3DxKVcbULXxHh6pHX6ymzkHkqOrGVk=";

  description = "The Firefox web browser";
  homepage = "https://www.mozilla.org/firefox";
  license = "mpl20";
  maintainers = [ "spease" ];
}
```
```
{ darwin }:

darwin.installApplication rec {
  pname = "divvy";
  version = "1.5.1";

  url = "https://mizage.com/downloads/Divvy_${version}.zip";
  sha256 = "0lwsz0ci3akd3r178h7gisjbdydcp3yv31qafqkhwksyildc88r8";

  description = "Click-and-drag popup grid window manager";
  homepage = "https://mizage.com/divvy";
  maintainers = [ "spease" ];
  license = "unfree";
}
```
```
{ darwin }:

darwin.installApplication rec {
  pname = "f.lux";
  version = "41.5";

  url = "https://justgetflux.com/mac/Flux${version}.zip";
  sha256 = "/7aSsJu7MOjnDsionAdu3oygBqvTuZB2DJIYrmZ7DPs=";

  description = "Reddens computer screen in the evening";
  homepage = "https://justgetflux.com/";
  maintainers = [ "spease" ];
  license = "free";
}
```
```
{ darwin, lib }:

darwin.installApplication rec {
  pname = "mountain-duck";
  version = "4.9.0.18884";

  url = "https://dist.mountainduck.io/Mountain%20Duck-${version}.zip";
  sha256 = "l4eFm5CxqVCeJZ4B2rLx57y4tlB5gI/E+nvfH4Ql92I=";

  description = "Lets you mount network storage as a disk";
  homepage = "https://mountainduck.io/";
  license = "unfree";
  maintainers = [ "spease" ];
}
```
```
{ darwin }:

darwin.installApplication rec {
  pname="signal-desktop";
  version="5.24.0";

  url="https://updates.signal.org/desktop/signal-desktop-mac-${version}.dmg";
  sha256="XEmK8Z4wuzfWd6YU8sNsTmKE+JzwF0EwhoKMCCoGKCM=";

  description="Private, simple, and secure messenger";
  homepage="https://www.signal.org/";
  license="free";
  maintainers="spease";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147567
base-commit: 3c27d0b5e6490e43cdf6dcd02bfd69cd3bfd96e5
