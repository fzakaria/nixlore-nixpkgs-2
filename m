From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 15:58:23 +0000
Message-ID: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update derivations in the `gst_all_1` attribute path. Apparantly, for documentation, the "core" plugin needs a new package `hotdoc` - https://github.com/NixOS/nixpkgs/pull/98767 . But even with it, a configure error appears:

```
Program hotdoc found: YES
Program hotdoc found: YES (/nix/store/4p6l8l5z1h4rh1zd7hlcrhcxcz136slr-hotdoc-0.12.2/bin/hotdoc)

docs/meson.build:60:12: ERROR: Problem encountered: Documentation enabled but gi-extension missing
```

Hotdoc supposed to have builtin extensions according to: https://hotdoc.github.io/extensions.html

And:

```
nix-store --read-log $(nix-build --no-out-link -A hotdoc) | grep extensions/gi/
```

(When run with https://github.com/NixOS/nixpkgs/pull/98767 merged, or from [this branch](https://github.com/doronbehar/nixpkgs/tree/pkg/gst_all_1/dirty)).

My work is in https://github.com/doronbehar/nixpkgs/blob/pkg/gst_all_1/dirty/pkgs/development/libraries/gstreamer/core/default.nix#L52-L53 

cc @ttuegel @matthewbauer .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98769
