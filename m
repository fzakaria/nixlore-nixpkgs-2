From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: allow changing the name of `name`
Date: Tue, 28 Feb 2023 14:19:55 +0000
Message-ID: <218812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218812
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides a way to fïx https://github.com/nix-community/home-manager/issues/3716

Adds a new `nameArgument` argument to `submoduleWith` that allows changing which argument the "name" (last item of `loc`, i.e. attribute name or option name this submodule appears under) is bound to.

This avoids conflicts when `moduleType` is used inside a submodule, where `name` would be set to both the outer submodule's name and the inner one's. If the outer submodule type sets `nameArgument` to something different, `moduleType` will continue using `name`, avoiding the conflict.

Ideally, there should probably be a way to change the inner `name` too to remove all ambiguity.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218812
base-commit: 723a8c9eac09c976b55dbad19d7dff0cc2f1035b
