From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 02 Jan 2021 07:46:51 +0000
Message-ID: <106599.c753444314@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-753444314
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's still now the debate of whether end user applications that use gnuradio, should be defined in all-packages.nix with gnuradio.callPackage or somewhere else? As far as I understand, the problem is that we don't want them to be part of gnuradio.pkgs and we don't like that gnuradio.callPackage is used in all-packages.nix (out of scope) right?

Do it like Python. Libraries are in `python-packages.nix`, and their functions have parameters for every library and function that is needed to build the library at hand, and applications are in `all-packages.nix`, and you need to pass in the interpreter or package set instead of individual packages. That way, you just use the `callPackage` of `all-packages.nix`.
