From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Make it easy to try out content-addressed derivations
Date: Fri, 23 Apr 2021 09:15:38 +0000
Message-ID: <120316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120316
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make it easier to try [content-addressed derivations](https://github.com/tweag/rfcs/blob/cas-rfc/rfcs/0062-content-addressed-paths.md) in nixpkgs:

1. Make it easy to mark an individual derivation as ca, by just setting `__contentAddressed = true`
2. Add a mechanism to make all the derivations content-addressed by default (*via* a config field or an environment variable)[^1]

Unless I messed something up, this shouldn't cause any rebuild by default.

[^1]: I don't know whether that's the best way to do it. It might be better to instead/in addition have a dedicated package set (like `pkgsStatic`). I defer to more competent people on that matter.

###### Things done

- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
    Ensured that `nixpkgs-review` wasn't reporting any change
- [x] Ensured that relevant documentation is up to date
    I intentionally didn't document it as it's still experimental
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @edolstra @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120316
base-commit: 2a04a9ce4400fa582d254e532e75c9e36a16bce3
