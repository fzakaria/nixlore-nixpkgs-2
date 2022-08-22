From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] `command-not-found` flake support
Date: Mon, 22 Aug 2022 14:48:28 +0000
Message-ID: <187892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187892
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes https://github.com/NixOS/nixpkgs/issues/185692.

Add support for `nix shell` to `command-not-found` to benefit from flake's nix expression evaluation caching [0], and to benefit NixOS systems by using the system's version of nixpkgs (if flake's nixpkgs has been pinned to nixos's with `nix.registry.nixpkgs.flake = nixpkgs`[1]) 

To enable, set the environment variable `NIX_AUTO_RUN_FLAKE`.

[0] https://www.tweag.io/blog/2020-06-25-eval-cache/
[1] https://www.tweag.io/blog/2020-07-31-nixos-flakes#pinning-nixpkgs

###### Things done

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187892
base-commit: 47c6a9bf34ef3e55440f4daba1b13110e63d81e4
