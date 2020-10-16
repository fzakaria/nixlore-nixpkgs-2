From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Fri, 16 Oct 2020 10:44:12 +0000
Message-ID: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Consider this:

https://github.com/NixOS/nixpkgs/blob/0826f2efaed5c64d3c574f87dd4dcf978207f576/pkgs/top-level/all-packages.nix#L21555-L21562

Where all other `libsForQt5.callPackage` usages in `all-packages.nix` use `libsForQt515`. This causes incompatibilities if derivations available in `kdeApplications` are used in conjunction with expressions called with `libsForQt5.callPackage` used in `all-packages.nix`.

**To Reproduce**

For example, `kile` has:

https://github.com/NixOS/nixpkgs/blob/0826f2efaed5c64d3c574f87dd4dcf978207f576/pkgs/applications/editors/kile/default.nix#L51-L52

Which causes it to have the environment of `kdeApplications.konsole` in it's wrapper. The environment of `kdeApplications.konsole` has qt514 vars but `kile` is built with `qt515` causing it not to start.

**Additional context**

A fix for this should be similar to the sprint in #99956 . FYI @piegamesde .

**Notify maintainers**

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100707
