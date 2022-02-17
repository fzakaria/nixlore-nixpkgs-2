From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: rename name to pname&version
Date: Thu, 17 Feb 2022 15:17:36 +0000
Message-ID: <158960.rc809162434@nixpkgs.nixlore.dev>
In-Reply-To: <158960.rc806698239@nixpkgs.nixlore.dev>
References: <158960@nixpkgs.nixlore.dev> <158960.rc806698239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158960#discussion_r809162434
X-GitHub-Login: AndersonTorres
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

From the POV of Nix interpreter, this is merely cosmetical.
I particularly prefer pname, if there is any reason to put different names.
