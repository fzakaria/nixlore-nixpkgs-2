From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 24 Sep 2020 09:13:40 +0000
Message-ID: <98541.rc494161920@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc493490297@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc493490297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r494161920
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -157,9 +180,26 @@ in rec {
> [...]
> +          shell = "${bootstrapTools}/bin/bash";
> +          inherit (self) stdenvNoCC;
> +
> +          nativeTools  = false;
> +          nativeLibc   = false;
> +          inherit (self) buildPackages coreutils gnugrep;
> +          libc         = self.pkgs.darwin.Libsystem;
> +          bintools     = { name = "bootstrap-stag0-binutils"; outPath = bootstrapTools; };

Pushed as a fixup, will squash later
