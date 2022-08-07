From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: fix on darwin
Date: Sun, 07 Aug 2022 02:09:24 +0000
Message-ID: <185351.rc939596003@nixpkgs.nixlore.dev>
In-Reply-To: <185351.rc939595372@nixpkgs.nixlore.dev>
References: <185351@nixpkgs.nixlore.dev> <185351.rc939595372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185351#discussion_r939596003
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

inclined to say the latter :) but if we're being pedantic, why not `(which also uses make-options-doc)`?
