From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Thu, 10 Aug 2023 18:40:36 +0000
Message-ID: <248206.c1673723734@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1673723734
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__splicedPackages contains spliced packages
splicing adds the `__spliced` attribute set to the package
mkDerivation then picks `__spliced.buildHost` for `nativeBuildInputs` https://github.com/NixOS/nixpkgs/blob/86c83ab79d71084b4b107adf4c3838b7cbcc6446/pkgs/stdenv/generic/make-derivation.nix#L212

and `__spliced.hostTarget` for `buildInputs` https://github.com/NixOS/nixpkgs/blob/86c83ab79d71084b4b107adf4c3838b7cbcc6446/pkgs/stdenv/generic/make-derivation.nix#L212
