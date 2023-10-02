From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC 140 migration plan
Date: Mon, 02 Oct 2023 20:26:46 +0000
Message-ID: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my current plan to implement [part 2 of RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-2-automated-migration):

0. Implement a strategy to make it easy to increase the strictness of the `pkgs/by-name` CI check:
   - https://github.com/NixOS/nixpkgs/issues/256788
   - https://github.com/NixOS/nixpkgs/pull/272395
2. Require packages that use `pkgs/by-name` to not be defined with an `{ }` argument in `all-packages.nix`:
   - https://github.com/NixOS/nixpkgs/pull/256792
   - https://github.com/NixOS/nixpkgs/pull/272395
   - https://github.com/NixOS/nixpkgs/pull/274591
4. Require new packages using `callPackage` to use `pkgs/by-name`
   - https://github.com/NixOS/nixpkgs/pull/278805
   - https://github.com/NixOS/nixpkgs/pull/275539
6. Try to migrate all packages that don't cause failures or output path changes
   - https://github.com/NixOS/nixpkgs/pull/354531
   - still left to do:
     - defined in individual files
     - with override (`callPackage ./foo.nix { foo = bar; }`)

Ping the Nixpkgs Architecture Team, @roberth @Ericson2314 @tomberek @aakropotkin @DavHau @phaer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258650
