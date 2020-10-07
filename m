From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Wed, 07 Oct 2020 15:26:49 +0000
Message-ID: <99956.c705013005@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705013005
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many `libsForQt514.callPackage` attributes in all-packages.nix . Some of which call expressions that import `pythonPackages` which then use `pyqt5` and that pyqt5 is built with qt5.15.. Most of these pinnings were made in https://github.com/NixOS/nixpkgs/commit/22167ae45fb27fac1e6aec7d1bf6ce82516fcb12 , not sure where @ttuegel got the list of what broke with qt5.15.

In any case, If it'll turn out that we can't switch to `libsForQt5.callPackage` for these packages, I'm afraid we'll wind up with many more ugly `qutebrowser` like overrides.. Do you think @FRidh we could make that a bit prettier?
