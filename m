From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backintime-qt4: unbreak
Date: Tue, 03 Nov 2020 15:15:37 +0000
Message-ID: <102417.c721190996@nixpkgs.nixlore.dev>
In-Reply-To: <102417@nixpkgs.nixlore.dev>
References: <102417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102417#issuecomment-721190996
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freezeboy Sorry, let me document what I've changed:

* added a missing space in https://github.com/NixOS/nixpkgs/commit/3d39d256e818bc6e0976a9452b4e0e32ef93d0ef#diff-189f4e80141b1b016da37c29f47a856298323b67a906b47c5359a38c0f6c4e21R4
* renamed file from qt5.nix to qt.nix
* changed value of the `name` attribute from `backintime-qt5` to `backintime-qt` so that it matches the name of the package in all-packages.nix
* replaced `qt5.callPackage` with `libsForQt5.callPackage`
* replaced `substituteInPlace configure --replace "/.." ""` with `substituteInPlace configure --replace '"/../etc' '"/etc'` to prevent accidental substitutes
