From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x: 1.61 -> 1.62
Date: Sat, 25 Mar 2023 15:42:38 +0000
Message-ID: <223047.rc1148392817@nixpkgs.nixlore.dev>
In-Reply-To: <223047.rc1148391779@nixpkgs.nixlore.dev>
References: <223047@nixpkgs.nixlore.dev> <223047.rc1148391779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223047#discussion_r1148392817
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/snes9x/default.nix b/pkgs/applications/emulators/snes9x/default.nix
> @@ -29,40 +34,37 @@ stdenv.mkDerivation rec {
> [...]
>      # Doesn't affect non CC builds
>      (fetchpatch {
> -      url = "https://mirror.its.dal.ca/gentoo-portage/games-emulation/snes9x/files/snes9x-1.53-cross-compile.patch";
> -      sha256 = "sha256-ZCmnprimz8PtDIXkB1dYD0oura9icW81yKvJ4coKaDg=";
> +      url = "https://github.com/snes9xgit/snes9x/commit/f39ab408f4151c16d44e45470cc0736ffb2803f8.patch";
> +      hash = "sha256-GMlHBsADEF+rycmEVgpWy220hZwld5D2e8fsYA7HblM=";
>      })
>    ];

This is a patch (https://github.com/snes9xgit/snes9x/commit/f39ab408f4151c16d44e45470cc0736ffb2803f8) I contributed upstream which includes new `configure` file which doesn't need to be rebuilt (as the patch contains rebuilt `configure` file) and which will probably be included with Snes9x 1.63. The old patch doesn't work due to some refactors in `configure.ac` which make it not merge cleanly.
