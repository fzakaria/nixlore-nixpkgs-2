From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubebox: init at 0.8.0
Date: Sat, 04 Jul 2020 02:17:44 +0000
Message-ID: <92243.c653709267@nixpkgs.nixlore.dev>
In-Reply-To: <92243@nixpkgs.nixlore.dev>
References: <92243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92243#issuecomment-653709267
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The external effects in `pkgs/development/node-packages/node-packages.nix` seem scary to the freshman who did it.

---
Got it, [it's normal](https://github.com/NixOS/nixpkgs/commit/cd2fe35267dcc70ec71325c2d1e52a0ef1a4810b)

I did literally as told [by the docs](https://raw.githubusercontent.com/NixOS/nixpkgs/master/doc/languages-frameworks/node.section.md):

> To add a package from NPM to nixpkgs:
>
> 1. Modify `pkgs/development/node-packages/node-packages.json` to add, update
    or remove package entries to have it included in `nodePackages` and
    `nodePackages_latest`.
> 2. Run the script: `(cd pkgs/development/node-packages && ./generate.sh)`.
> 3. Build your new package to test your changes:
    `cd /path/to/nixpkgs && nix-build -A nodePackages.<new-or-updated-package>`.
    To build against the latest stable Current Node.js version (e.g. 14.x):
    `nix-build -A nodePackages_latest.<new-or-updated-package>`
> 4. Add and commit all modified and generated files.
