From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Thu, 03 Sep 2020 20:59:19 +0000
Message-ID: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects an issue from
https://github.com/NixOS/nixpkgs/pull/96223, where darwin/macOS static
compilation is broken. The issue is that stdenv.hostPlatform.isStatic
is only set on Linux:

https://github.com/NixOS/nixpkgs/blob/916815204eac9e4a41f263dd9855e51380135674/pkgs/top-level/stage.nix#L221

and not macOS or other platforms. This means that we can’t static
compile on platforms platforms that can’t cross-compile to themselves.
To fix this, move isStatic from stdenv.hostPlatform to stdenv. This
avoids the need to have stdenv.hostPlatform != stdenv.buildPlatform.

We still can have something similar to isStatic in
stdenv.hostPlatform, but instead of being a configurable value, it is
now called ‘hasDynamicLoader’. This should be true for everything but
a few specific platforms we support.

This also makes some weird cases less confusing. For instance, `import nixpkgs { crossSystem = { system = builtins.currentSystem; isStatic = true; }` would be expected to provide static stdenv, but it actually doesn't.

/cc @vcunat @ericson2314 @KAction

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97047
base-commit: 652b2d6dba246abd696bc6f2cb8b30032ed4fb56
