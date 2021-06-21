From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.texdoc: build Data.tlpdb.lua
Date: Mon, 21 Jun 2021 09:38:50 +0000
Message-ID: <127492.c864889739@nixpkgs.nixlore.dev>
In-Reply-To: <127492@nixpkgs.nixlore.dev>
References: <127492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127492#issuecomment-864889739
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, in the nix-shell you mentioned I can use texdoc.  It lists 33 files with `texdoc -l .`. But when I try to install a bigger texdoc combination with `nix-shell -I nixpkgs=. -p 'texlive.combine { inherit (texlive) texdoc luatex scheme-full  algorithms collection-fontsextra babel  babel-german collection-fontsrecommended; pkgFilter = (pkg: with lib; with pkg; elem tlType [ "run" "bin" ] || elem pname [ "core" "texdoc" ]); }'` it still only lists 33 packages.

Is there something missing?  Do the sources for the default tex packages in nixpkgs even contain docs?
