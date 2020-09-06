From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lorri: add package option
Date: Sun, 06 Sep 2020 23:16:39 +0000
Message-ID: <97314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97314
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sometimes I need `lorri` to track master for changes that have not yet made it into nixpkgs.
Previously, I did this by overriding `src` as shown [here](https://github.com/evanjs/nixos_cfg/blob/d198978219368158f19d83266f9da69b30948319/config/new-modules/profiles/desktop.nix#L191).
As of https://github.com/target/lorri/pull/168 / https://github.com/target/lorri/pull/168/commits/0ccdfa7a39525667ab2901db569b9c28665fe2dd, this is no longer possible.

I did try to utilize `overrideAttrs`, but encountered issues simply setting the `rev` and etc., due to the nature of lorri's `src`.

###### Things done
- Add a `package` option to the `lorri` module
- Tested via `nixos-rebuild switch -I nixpkgs=.` (from a local `nixpkgs` clone)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97314
base-commit: ce6bc4dbc7821bc271e6ae5d25b57075c4ce877f
