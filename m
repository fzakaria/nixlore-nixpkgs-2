From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attempting to build Iosevka Sparkle results in monospace (should be proportional)
Date: Sun, 16 Aug 2020 18:35:20 +0000
Message-ID: <95610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95610
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to use overrides in the `iosevka` package to build the proportional Iosevka Sparkle variant, but the resulting font is monospaced.

**To Reproduce**
Steps to reproduce the behavior:
1. The relevant parts of my `configuration.nix`:
```nix
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> { config = config.nixpkgs.config; };
in
{
  # -snip-
  nixpkgs.config.packageOverrides = pkgs: {
    iosevka-sparkle = unstable.iosevka.override {
      set = "sparkle";
      privateBuildPlan = {
        family = "Iosevka Sparkle";
        design = [
          "type"
          "v-at-fourfold"
          "v-j-narrow-serifed"
          "no-cv-ss"
          "no-ligation"
        ];
        upright = [
          "v-i-serifed"
          "v-l-serifed"
          "v-f-serifed"
          "v-r-serifed"
        ];
        italic = [
          "v-i-italic"
          "v-l-italic"
          "v-f-tailed"
          "v-r-top-serifed"
        ];
        oblique = [
          "v-i-serifed"
          "v-l-serifed"
          "v-f-serifed"
          "v-r-serifed"
        ];
        quasiProportionalDiversity = 1;
        snapshotFamily = "iosevka-sparkle";
        widths = {
          normal =
            {
              shape = 576;
              menu = 5;
              css = "normal";
            };
          };
        };
      };
      # -snip-
    };

  fonts.fonts = with pkgs; [
    # -snip-
    iosevka-sparkle
  ];
  # -snip-
}
```
2. `nix-rebuild test`
3. Use "Iosevka Sparkle" in e.g. Libreoffice Writer

**Expected behavior**
"Iosevka Sparkle" should be proportional but is monospaced

**Screenshots**

![20200816_19h26m51s_grim](https://user-images.githubusercontent.com/13547699/90341331-a451e200-dff6-11ea-9766-e838d6349c50.png)

**Additional context**
I took the paramters used in `privateBuildPlan` from https://github.com/be5invis/Iosevka/blob/master/build-plans.toml

**Notify maintainers**

@cstrahan
@jfrankenau
@ttuegel
@babariviere
@rileyinman

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.03.2791.05195accdc5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2791.05195accdc5, nixos-unstable-20.09pre237781.32b46dd897a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - iosevka
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95610
