From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 18:03:38 +0000
Message-ID: <99956.c705733742@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705733742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit: Both kapidox and kdoctools _do_ in fact depend and reference qt:

https://github.com/NixOS/nixpkgs/blob/0790b3e4dc797a097175eb14361dab32217c1a00/pkgs/top-level/all-packages.nix#L10824-L10825

And `kdeconnect` used them instead of their versions inside it's `libsForQt5` attribute set.
