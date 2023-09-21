From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 06:10:00 +0000
Message-ID: <256433.c1728913462@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728913462
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/47e16949188b478df47bd18be4e52b34f2b2a830/pkgs/top-level/all-packages.nix#L15984-L15991

the comment says it's intended that it should be using the gcc from stdenv but replaceStdenv doesn't replace the toplevel `gcc`.

Maybe a conditional could be added to https://github.com/NixOS/nixpkgs/blob/47e16949188b478df47bd18be4e52b34f2b2a830/pkgs/top-level/all-packages.nix#L15814-L15820

`if stdenv.cc.isGNU then lib.versions.major stdenv.cc.version else ...`
