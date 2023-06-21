From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Wed, 21 Jun 2023 11:06:00 +0000
Message-ID: <132352.c1600635846@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1600635846
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's go back to the original issue, though.
The problem is that pkgconfig is bad at picking the right architecture. (As I said on https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1454751514)

I see two ways to fix this:
1) The dirty way is in `builder-wow.sh`, before starting to configure the 32 build, to prune out all 64 bit derivations from `PKG_CONFIG_PATH`. Or alternatively, replace it with `PKG_CONFIG_PATH` from `wine32`. Problem is... how do I do that?

2) Rework how `wine-wow` is built. Instead of building everything in a single derivation, split `wine64` in two derivations: one that stops after building (let's call it `wine64Build`), and the other (the actual `wine64`) that finishes from where wine64Build left off. This way, we can use `wine64Build` as a starting point for `wine-wow`, and have only 32 bit dependencies in the environment.
Problem is, in nixpkgs Wine wasn't set up for doing all this. For example, staging patches are obtained by overriding the derivation, meaning that `wine64Build` won't be patched since it's just an input. Other example, Wine uses a fully fledged builder that isn't meant to be divided in phases like this.
