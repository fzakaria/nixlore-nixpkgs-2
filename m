From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: refactor
Date: Tue, 06 Dec 2022 22:36:28 +0000
Message-ID: <204370.rc1041538002@nixpkgs.nixlore.dev>
In-Reply-To: <204370.rc1041427540@nixpkgs.nixlore.dev>
References: <204370@nixpkgs.nixlore.dev> <204370.rc1041427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204370#discussion_r1041538002
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -109,17 +105,15 @@ stdenv.mkDerivation rec {
> [...]
> -    ./emuopts.patch
> +    # by default MAME assumes that paths with stock resources are relative and
> +    # that you run MAME changing to install directory, so we add absolute paths
> +    # here
> +    (substituteAll {
> +      mamePath = "$out/opt/mame";
> +      src = ./001-use-absolute-paths.diff;
> +    })

I will "document" this.
