From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Sun, 27 Sep 2020 15:29:55 +0000
Message-ID: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows submodules to use a custom `evalModules` function, which is useful when the modules aren't compatible with the default version, especially for the `lib` module argument.

Note that previously it was possible to pass a custom `lib` argument using `specialArgs.lib`. However that still evaluated the modules using the standard `lib.evalModules`, which causes problems when e.g. `specialArgs.lib.mkOption` uses a newer nixpkgs version that adds another `mkOption` attribute (like https://github.com/NixOS/nixpkgs/pull/97114) but the standard `lib.evalModules` can't handle that attribute yet.

This allows fixing of https://github.com/Infinisil/nixus/issues/34
This is an extension of https://github.com/NixOS/nixpkgs/pull/75031

Ping @roberth @bqv

###### Things done

- [x] Added tests for all relevant features
- [x] Added docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98952
base-commit: 31a4e2e28bf29fc5ab1f70d28b5dbc2205a638a0
