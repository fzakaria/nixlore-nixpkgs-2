From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: allow extra configuration flags to be sent to configure script
Date: Sun, 23 Oct 2022 00:42:17 +0000
Message-ID: <197296.c1287962869@nixpkgs.nixlore.dev>
In-Reply-To: <197296@nixpkgs.nixlore.dev>
References: <197296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197296#issuecomment-1287962869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the fact that this won't evaluate in the current form, I don't really see an advantage in `ghc.override { extraConfigureFlags = …; }` over `ghc.overrideAttrs (old: { configureFlags = old.configureFlags ++ [ … ]; })`.

In general there are often intertwining assumptions in the derivation between dependency specifications, `build.mk`, configure flags etc., so just passing a configure flag is not going to give you the results you want usually (exceptions prove the rules, of course!), so I don't want to make that a first class interface.

We usually have first class interfaces for often used customization options and I would count DWARF to be one of them. Unfortunately, I (apparently) lacked the time in the summer to port the support for this to 9.4 (or I forgot that that release shipped it). In any case, I would review and accept any PR that added an `enableDwarf` input to the GHC derivations.

Creating such a change shouldn't be too hard, there is [an expression for 9.3.x GHC](https://github.com/NixOS/nixpkgs/blob/release-22.05/pkgs/development/compilers/ghc/head.nix) (but also review [today's expression](https://github.com/NixOS/nixpkgs/blob/85ca72b2e4a857e4b0a5844c6443988f65b19fe9/pkgs/development/compilers/ghc/common-hadrian.nix#L68-L75)) you can base your changes on – just search for `enableDwarf`.
