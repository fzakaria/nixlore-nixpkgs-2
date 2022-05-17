From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Tue, 17 May 2022 19:54:23 +0000
Message-ID: <152988.rc875209331@nixpkgs.nixlore.dev>
In-Reply-To: <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
References: <152988@nixpkgs.nixlore.dev> <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988#discussion_r875209331
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -60,24 +60,46 @@ stdenv.mkDerivation rec {
>    # Not using patches option to make it easy to patch, for example, dmd and
>    # Phobos at same time if that's required
>    patchPhase =
> -  lib.optionalString (builtins.compareVersions version "2.092.1" <= 0) ''
> +
> +  # Migrates D1-style operator overloads in DMD source, to allow building with
> +  # a newer DMD
> +  lib.optionalString (builtins.compareVersions version "2.088.0" < 0) ''

there's `lib.versionAtLeast` and `lib.versionOlder` in nixpkgs so use those if possible

https://nixos.org/manual/nixpkgs/stable/#sec-functions-library-strings
