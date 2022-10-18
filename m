From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv4 depends on multiple versions of OpenBLAS, segfaults when used with scipy
Date: Tue, 18 Oct 2022 22:11:56 +0000
Message-ID: <196653.c1283066344@nixpkgs.nixlore.dev>
In-Reply-To: <196653@nixpkgs.nixlore.dev>
References: <196653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196653#issuecomment-1283066344
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt `opencv4` using an overlay setting `openblas = self.openblasCompat;` and confirmed that it depends on `openblasCompat` only and plays nicely with scipy and skimage.

@risicle's change https://github.com/NixOS/nixpkgs/pull/90259 looks related, but it was only merged to 20.03 and not master pending the `blas` provider mechanism. Is the issue that `opencv` [depends](https://github.com/NixOS/nixpkgs/blob/e188e93b8fb8028de3a9d44158d384d4d8411cfa/pkgs/development/libraries/opencv/4.x.nix#L34) directly on `openblas` rather than using `blas.provider`?
