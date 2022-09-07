From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nokogiri build failure when building ruby+rails environment
Date: Wed, 07 Sep 2022 01:25:30 +0000
Message-ID: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define a Gemfile as follow:
```
# frozen_string_literal: true
source "https://rubygems.org"
# gem "rails"
gem "rails", "~> 7.0"
gem "nokogiri", "~> 1.13"
```
2. generate Gemset.lock+gemset.nix with bundler+bundix
    `bundix -l`
3. Generate a basic nix shell.nix, e.g. `bundix -i`:
```
with (import <nixpkgs> {});
let
  env = bundlerEnv {
    name = "petal-pokedex-bundler-env";
    inherit ruby;
    gemfile  = ./Gemfile;
    lockfile = ./Gemfile.lock;
    gemset   = ./gemset.nix;
  };
in stdenv.mkDerivation {
  name = "petal-pokedex";
  buildInputs = [ env ];
}
```
4. build this shell.nix

### Build log
```
log here if short otherwise a link to a gist
```
https://gist.github.com/DrPyser/69695ff1142be461a81c07cf2d09ae68

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220720.26fe761`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.11.337967.573603b7fdb, nixos-unstable"`
 - channels(drpyser): `"home-manager-21.11, nixos-21.11.337011.e7d63bd0d50, nixos-unstable-22.05pre363562.30d3d79b7d3, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/home/drpyser/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190084
