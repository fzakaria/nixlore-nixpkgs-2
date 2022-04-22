From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ruby 4 4
Date: Fri, 22 Apr 2022 13:25:47 +0000
Message-ID: <169657.c1106514397@nixpkgs.nixlore.dev>
In-Reply-To: <169657@nixpkgs.nixlore.dev>
References: <169657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169657#issuecomment-1106514397
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169657` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- ruby_2_4: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ruby_2_4:

warning: build-tools-in-build-inputs
autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/ruby/default.nix:125:13:
```
    |
125 |             buildInputs = [ autoconf ]
    |             ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `fetchFromSavannah`.
Near pkgs/development/interpreters/ruby/default.nix:56:13:
```
   |
56 |           , fetchFromSavannah
   |             ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/development/interpreters/ruby/default.nix:57:13:
```
   |
57 |           , fetchFromGitHub
   |             ^
```
