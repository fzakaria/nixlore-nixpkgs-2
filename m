From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] perlPackages.CompressRawZlib: doCheck = false; for now
Date: Sat, 02 Apr 2022 13:08:33 +0000
Message-ID: <166910.c1086637319@nixpkgs.nixlore.dev>
In-Reply-To: <166910@nixpkgs.nixlore.dev>
References: <166910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166910#issuecomment-1086637319
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm speculating that the build failures in `libreoffice` may be caused by some incompatibility with the bundled zlib in `libreoffice`, seeing that both the `fresh` and `still` variants reference a zlib-1.2.11 tarball. Maybe not related to `perlPackages.CompressRawZlib`. Cc: @7c6f434c 

https://github.com/NixOS/nixpkgs/blob/2cecd003b5d0694422ebb3eedfecfb5064260567/pkgs/applications/office/libreoffice/src-fresh/download.nix#L863-L869
https://github.com/NixOS/nixpkgs/blob/2cecd003b5d0694422ebb3eedfecfb5064260567/pkgs/applications/office/libreoffice/src-still/download.nix#L877-L883
