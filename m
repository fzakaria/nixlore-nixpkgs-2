From: "Melechtna" <Melechtna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GameConqueror
Date: Mon, 17 Jul 2023 02:13:00 +0000
Message-ID: <107650.c1637287599@nixpkgs.nixlore.dev>
In-Reply-To: <107650@nixpkgs.nixlore.dev>
References: <107650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107650#issuecomment-1637287599
X-GitHub-Login: Melechtna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug into this, and the problem seems to stem from 2 things, as I can get it to compile, but not fully run. The first problem is that the program seems to still be running on Python2, which NixOS already ree's at when you try to install it. The second problem is that, if you use a newer version of python, it complains about name spaces, which is a common issue when pygobject is running on a version of python that is "too new".

The solutions seem to be to either, patch out the check for gtk3, but patch files are voodoo magic to me, I do not understand how they work, and this seems like a terrible idea. Or to make a pipx venv within the nix profile, and just add everything needed for python 2.7, and it should theoretically work just fine from there, but I'm unsure if the pyvenv would create issues with sandboxing. Regardless, attached is the modifications I've made to the existing scanmem Nix Package, to get gameconqueror to compile and install.

It does install and compile it, but the above issues are where the roadblock comes in.
[default.nix.zip](https://github.com/NixOS/nixpkgs/files/12065628/default.nix.zip)

You can install it and see the result yourself using
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
In a terminal, but make sure the terminal is in the same directory when you extract it.
