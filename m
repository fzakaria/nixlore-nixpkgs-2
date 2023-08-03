From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 03 Aug 2023 23:56:53 +0000
Message-ID: <207435.c1664775407@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1664775407
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, in the meantime, something like https://github.com/DeterminateSystems/nix-installer/blob/c31535a824ec7a410d907c537d39910f1fdce37d/flake.nix#L118 seems to work well in terms of not taking a long time.

This looks like a semi-more-proper version of what @wucke13 suggested above. The issue with their approach is that they shouldn't have tried to use `pkgsStatic` at all, and just rely on the prebuilt libstd etc targets that Fenix provides, running the normal (non-static) rustc.

This may completely break if C dependencies get involved, though :/ ~~not even sure if the linked PR will fix that case, tbh.~~ (It should.)
