From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Sun, 25 Jun 2023 09:09:27 +0000
Message-ID: <239487.c1605963497@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1605963497
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the issue lies in qttools itself, for some reason after https://github.com/NixOS/nixpkgs/pull/223271, qttools depends on clang and llvm at runtime
https://github.com/NixOS/nixpkgs/blob/3ae20aa58a6c0d1ca95c9b11f59a2d12eebc511f/pkgs/development/libraries/qt-6/modules/qttools.nix#L12-L15
This doesn't seem to be the case on [arch](https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-tools/-/blob/main/PKGBUILD#L14) and [fedora](https://src.fedoraproject.org/rpms/qt6-qttools/blob/rawhide/f/qt6-qttools.spec#_52) @wineee @NickCao
