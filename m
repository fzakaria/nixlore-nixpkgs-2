From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Sun, 13 Jun 2021 17:47:34 +0000
Message-ID: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This patch refactors `nixosSystem` in a few ways.~

~Semantically, it changes two things:~
1. ~the `lib` argument that is passed to `nixos/lib/eval-config.nix` now defaults to `final`: this makes extensions of the lib (including `nixosSystem` itself) available in the modules by default.~
2. ~`system.nixos.versionSuffix` and `system.nixos.revision` are now also set in the VM configs, not only in the top-level config.~

~I have tested both of these things.~

~Syntactically, it removes a bit of duplication.~

The only thing that is now being done by this PR is to move the `addModuleDeclarationFile` bit into `eval-config.nix` as it doesn't only make sense for flake configs.

cc @edolstra @cole-h

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126769
base-commit: 81cd4faec2e9857364aed877b01801c82eec1495
