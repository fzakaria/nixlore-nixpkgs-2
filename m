From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 02 Dec 2023 22:33:01 +0000
Message-ID: <234651.c1837269743@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1837269743
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I shortly changed the argument `mkDerivationBase` to a function `getMkDerivationBase` yesterday, trying to preserve a `buildPython*` functionality that takes `stdenv` as one of its input arguments to customize its `stdenv.mkDerivation` (see 7a0d08029866bef6dcc39d11d68ea6c52e12643d).

I reverted back to `mkDerivationBase` afterward because a usable value of `getMkDerivationBase` would be ugly and the specification would not be overridable, which contradicts the goal of `lib.extendMkDerivation`.

The `stdenv` specification should be done like `(buildPythonPackage.override { inherit stdenv; }} { ... }`, the way other build helpers would do.

The `.override` attribute of `buildPython*` gets lost because of problems inside `python-package-base.nix`, which is probably why `stdenv` is passed in such a strange way. #271762 brings back `buildPython*.override` and enable the `(buildPythonPackage.override { inherit stdenv; }} { ... }` way of custom stdenv specification.
