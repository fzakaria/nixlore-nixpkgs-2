From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: rename name to pname&version
Date: Tue, 15 Feb 2022 13:20:38 +0000
Message-ID: <158960.rc806822917@nixpkgs.nixlore.dev>
In-Reply-To: <158960.rc806698239@nixpkgs.nixlore.dev>
References: <158960@nixpkgs.nixlore.dev> <158960.rc806698239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158960#discussion_r806822917
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -13,7 +13,7 @@
>  stdenv.mkDerivation rec {
>    # Note the revision needs to be adjusted.
>    version = "6.3";
> -  name = "ncurses-${version}" + lib.optionalString (abiVersion == "5") "-abi5-compat";
> +  pname = "ncurses" + lib.optionalString (abiVersion == "5") "-abi5-compat";

but having the `-abi5-compat` behind the version does not feel right for me.
the only point where this option is used: [`pkgs/development/embedded/arduino/arduino-core/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/embedded/arduino/arduino-core/default.nix#L49)
