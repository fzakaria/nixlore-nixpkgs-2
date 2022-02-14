From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] comixcursors: init at 0.9.2
Date: Mon, 14 Feb 2022 23:49:11 +0000
Message-ID: <160069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160069
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To have the Comix Cursors mouse theme, since it was not in `nixpkgs`.  Other distros have provided it for a long time, and some people and I like to use it.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
- Tested, as applicable:
  - [X] `nix-build -K -A comixcursors.all` (and other output variants)
  - [X] `nixos-rebuild build -I nixpkgs=$MY/nixpkgs -I nixos-config=$MY/nixos-config/configuration.nix --fast`
  - [X] I've been [using a variety of the variants on NixOS](https://github.com/DerickEddington/nixos-config/blob/f28d88c1e63daa946e6d87c8ee7f4d7ed6b6aad3/configuration.nix#L148-L154) for some months.
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] Release notes changes.  (Seems unnecessary for only adding this new simple package.)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

##### Notes

###### Many outputs: one per cursor variant

I designed this package to have a separate output for each variant (color * opacity * thickness * handedness) of the cursors, because there are so many variants (48) and installing them all is over 100 MiB, and some users (e.g. [myself](https://github.com/DerickEddington/nixos-config/blob/f28d88c1e63daa946e6d87c8ee7f4d7ed6b6aad3/configuration.nix#L162-L168)) will only want a smaller subset of them.  I also designed it to **not** install a default output, because there is not a variant that is the obvious default.  I documented these aspects in `meta.longDescription`, and I wrote comments in the package's source about them.

This design causes usage like `environment.systemPackages = [pkgs.comixcursors]` (i.e. no output attribute) to not install any variant.  It is required to instead use the output attributes like `pkgs.comixcursors.Blue`.  But usage like `nix-build -A comixcursors` (again, no output attribute) does use the first output as an assumed default (which I made be the basic black variant).

I think it makes sense to have these separate outputs of the single package, because building the upstream source builds all the variants together.  I figured this design is not an issue because NixOS's prebuilt binary substitutions system will be building them all anyway and users will get only the particular substitutions for the subset of outputs they choose to install.

###### All platforms

I defined `meta.platforms = lib.platforms.all` because this package installs only data files of cursors, which hypothetically could be of interest with non-unix platforms for some users, even though the cursors are intended for the X Window System (or maybe only for X.Org).  The set of installed files contains some symlinks (to other files within a same directory), and I don't know if that would be a problem for non-unix platforms as handled by Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160069
base-commit: d81f048ef4ce360ba2d11d3d7c94398be134b380
