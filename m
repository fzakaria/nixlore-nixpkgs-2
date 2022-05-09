From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-files: mark broken on darwin
Date: Mon, 09 May 2022 16:58:52 +0000
Message-ID: <172198.rc868224264@nixpkgs.nixlore.dev>
In-Reply-To: <172198.patch.43cbc7f79f3a@nixpkgs.nixlore.dev>
References: <172198@nixpkgs.nixlore.dev> <172198.patch.43cbc7f79f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172198#discussion_r868224264
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
> @@ -31,5 +31,6 @@ buildPythonPackage rec {
>      description = "Python library to edit the ROM of Pokémon Mystery Dungeon Explorers of Sky";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ xfix marius851000 ];
> +    broken = stdenv.isDarwin; # pyobjc is missing

you have to add `stdenv` at the first line to use it here
