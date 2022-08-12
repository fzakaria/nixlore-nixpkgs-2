From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: fix on darwin
Date: Fri, 12 Aug 2022 03:33:51 +0000
Message-ID: <185351.rc944088464@nixpkgs.nixlore.dev>
In-Reply-To: <185351.rc939595372@nixpkgs.nixlore.dev>
References: <185351@nixpkgs.nixlore.dev> <185351.rc939595372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185351#discussion_r944088464
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -119,7 +119,11 @@ in rec {
>        buildInputs = [
>          pkgs.brotli
>          (let
> -          self = (pkgs.python3Minimal.override {
> +          # python3Minimal can't be overridden with packages on Darwin, due to a missing framework.
> +          # Instead of modifying stdenv, we take the easy way out, since most people on Darwin will
> +          # just be hacking on the Nixpkgs manual (which also uses this mechanism).

pretty much, yeah. the nixpkgs docs don't really need the merging aspect iwrc, it's just something they get for free. either phrasing is totally fine though, you decide which you like more :)
