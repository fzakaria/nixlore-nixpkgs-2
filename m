From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] lib.systems.examples: deprecate in preparation for removal
Date: Sat, 19 Aug 2023 01:19:06 +0000
Message-ID: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrates `pkgsCross` to `pkgsOn`, **which does not require a "blessed" list of approved platforms (`lib.systems.examples`)**.

- Before: `pkgsCross.aarch64-multiplatform.bash`
- After: `pkgsOn.aarch64.unknown.linux.gnu.bash`

Tasks
  - [x] Provide `pkgsOn`
  - [x] Change all uses of `pkgsCross` to `pkgsOn`
  - [x] Add `lib.warn` to `pkgsCross`
  - [ ] Eliminate direct uses of `lib.systems.examples`
    - The Hydra build scripts use `builtins.attrNames lib.systems.examples` to pre-populate a cache... migrating this is tricky for me to test correctly.
  - [ ] Add `lib.warn` to `lib.systems.examples`

Includes:

- https://github.com/NixOS/nixpkgs/pull/235230

Note: this doesn't try fix the "cognitive ugliness" of `pkgsCross`/`pkgsOn` being "inside" of `pkgs`.  That's an orthogonal problem, which is worth solving but also going to be a harder sell to the community because `.pkgsSomething.blah` is so syntactically convenient.  I don't want that debate to obstruct the removal of `lib.systems.examples`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250073
base-commit: 81e317ab65ff26ef67c5bb819af8e223f00a3e9e
