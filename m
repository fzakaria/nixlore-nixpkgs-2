From: "leiflm" <leiflm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] md4c: fix generated pkg-config .pc files
Date: Sun, 19 Sep 2021 16:08:30 +0000
Message-ID: <138286.c922497744@nixpkgs.nixlore.dev>
In-Reply-To: <138286@nixpkgs.nixlore.dev>
References: <138286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138286#issuecomment-922497744
X-GitHub-Login: leiflm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for meging this PR.

> In this case it can be filled as a bug/issue in Nixpkgs cmake scripts.

FWIW it _seems_ that the maintainers of the Nix CMake setup hook kind of [insist](https://github.com/NixOS/nixpkgs/commit/cfe7e12d389bafca6bf0fbee4b4c814f9d6aef32) that `CMAKE_INSTALL_LIBDIR` is absolute, because CMake's documentation states that it might as well be.

Yet, as we see here, this approach breaks any pkg-config input file that uses relocation as recommended. The setup hook maintainers seem to suggest that any package, that assumes that these directories are absolute, shall overwrite each variable (except the `CMAKE_INSTALL_PREFIX`).
