From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] botan3: init at 3.1.1
Date: Wed, 19 Jul 2023 12:47:11 +0000
Message-ID: <244212.rc1268025167@nixpkgs.nixlore.dev>
In-Reply-To: <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
References: <244212@nixpkgs.nixlore.dev> <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244212#discussion_r1268025167
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/3.0.nix b/pkgs/development/libraries/botan/3.0.nix
> @@ -0,0 +1,9 @@
> +{ callPackage, fetchpatch, lib, ... } @ args:
> +
> +callPackage ./generic.nix (args // {
> +  baseVersion = "3.1";
> +  revision = "1";
> +  sha256 = "sha256-MMhP6RmTapj+9TMfJGxiqiwOTSCFstRREgf2ogr6Oms=";
> +  # reconsider removing this platform marking, when MacOS uses Clang 14.0+ by default.
> +  meta.badPlatforms = [ lib.platforms.darwin ];

Ahh you would need to `overrrideAttrs` this derivation and add meta.badPlatforms there. My bad. Or you could add a `batPlatforms` flag to generic.nix
