From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation issue with linker search paths
Date: Sat, 15 Feb 2025 01:06:21 +0000
Message-ID: <139966.c2660594889@nixpkgs.nixlore.dev>
In-Reply-To: <139966@nixpkgs.nixlore.dev>
References: <139966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139966#issuecomment-2660594889
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a really annoying issue :(

The way I solved it is by doing
`RUSTFLAGS = libs.optional stdenv.hostPlatform.isMinGW "-L native=${windows.pthreads}/lib";`

This line
https://github.com/NixOS/nixpkgs/blob/8bb37161a0488b89830168b81c48aed11569cb93/pkgs/build-support/rust/build-rust-package/default.nix#L171
Doesn't work. I do not know why.
