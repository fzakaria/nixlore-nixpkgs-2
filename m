From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 14:55:10 +0000
Message-ID: <124866.rc641947929@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641935788@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641935788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641947929
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> +{ nixpkgs, systems }:

Coupling to nixpkgs in a broad sense is warranted. After all `stdenv` and its `mkDerivation` form the foundation of basically all Nix-lang based derivations out there, even if indirectly sometimes.
Enumerating the possible systems is definitely something `stdenv` should do and transposing an attrset does not constitute sufficient complexity to require a separate project.

I'm don't know if we should special-case `nixpkgs.legacyPackages` below though.
