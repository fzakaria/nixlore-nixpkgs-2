From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Tue, 13 Oct 2020 15:20:52 +0000
Message-ID: <99956.c707815553@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-707815553
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kile is no python package, so outside the scope of this issue.

In Principle, the problem is the same as the former python problem: `kdeApplications` and `kdeFrameworks` use qt514 (see their definitions in `pkgs/top-level/all-packages.nix`) and thus any package using `qt5` == `qt515` and `kdeFrameworks` have inconsistent qt5 versions in their scope.

Kile can simply be fixed by using `libsForQt514.callPackage` instead of `libsForQt5.callPackage`, or by updating kde to use qt 5.15 as well, analogously to this issue.
