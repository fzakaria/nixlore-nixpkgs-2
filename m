From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: compile optimized assembly code for x86_64
Date: Tue, 01 Feb 2022 12:50:50 +0000
Message-ID: <157305.rc796563236@nixpkgs.nixlore.dev>
In-Reply-To: <157305.patch.7319edcda5bb@nixpkgs.nixlore.dev>
References: <157305@nixpkgs.nixlore.dev> <157305.patch.7319edcda5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157305#discussion_r796563236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,5 +1,14 @@
> -{ stdenv, lib, fetchurl, p7zip }:
> -
> +{ stdenv, lib, fetchurl, p7zip, uasm, useUasm ? stdenv.isx86_64 }:
> +
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  platformSuffix =
> +    if useUasm then

We could also use lib.optionalString here but doesn't matter to much.
