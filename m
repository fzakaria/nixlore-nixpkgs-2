From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Sun, 05 Sep 2021 08:08:51 +0000
Message-ID: <136756.c913106711@nixpkgs.nixlore.dev>
In-Reply-To: <136756@nixpkgs.nixlore.dev>
References: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756#issuecomment-913106711
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked in Aug 2018: https://discourse.nixos.org/t/debug-symbols-for-nix-shell-and-nix-build/804/2?u=trofi

Bisected down to breakage at f110a182a66005782c0e58091bcda7243bf2a0ae:
```
$ git bisect bad
f110a182a66005782c0e58091bcda7243bf2a0ae is the first bad commit
commit f110a182a66005782c0e58091bcda7243bf2a0ae
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Aug 16 21:16:29 2021 -0400

    stdenv: Fix overriding + `overrideAttrs`

    The old stdenv adapters were subtly wrong in two ways:

     - `overrideAttrs` leaked the original, unoverridden `mkDerivation`.

     - `stdenv.override` would throw away any manually-set `mkDerivation`
       from a stdenv reverting to the original.

    Now, `mkDerivation` is controlled (nearly directly) via an argument, and
    always correctly closes over the final ("self") stdenv. This means the
    adapters can work entirely via `.override` without any manual `stdenv //
    ...`, and both those issues are fixed.

    Note hashes are changed, because stdenvs no previously overridden like
    `stdenvNoCC` and `crossLibcStdenv` now are. I had to add some
    `dontDisableStatic = true` accordingly. The flip side however is that
    since the overrides compose, we no longer need to override anything but
    the default `stdenv` from which all the others are created.

 pkgs/os-specific/linux/musl/default.nix |   1 +
 pkgs/stdenv/adapters.nix                | 125 +++++++++++++++++++-------------
 pkgs/stdenv/generic/default.nix         |   8 +-
 pkgs/stdenv/generic/make-derivation.nix |  13 ++--
 pkgs/top-level/stage.nix                |   7 +-
 pkgs/top-level/static.nix               |  24 ------
 6 files changed, 94 insertions(+), 84 deletions(-)
 ```
 Looks like it stems from the fact that `hello.stdenv` does not expose `.override` anymore, only `.overrides`.

/cc @Ericson2314 https://github.com/NixOS/nixpkgs/pull/134463
