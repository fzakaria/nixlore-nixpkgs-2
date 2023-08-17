From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation from x86_64 to arm64
Date: Thu, 17 Aug 2023 20:34:46 +0000
Message-ID: <249593.c1682937216@nixpkgs.nixlore.dev>
In-Reply-To: <249593@nixpkgs.nixlore.dev>
References: <249593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249593#issuecomment-1682937216
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs has built-in tooling for cross-compilation. Generally, you don't need to configure cross-compilation flags yourself.

For example, `ranger` is a Python application. You can cross-compile it for a Raspberry Pi by building `pkgsCross.aarch64-multiplatform.ranger`. You can see that the [package expression](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/file-managers/ranger/default.nix) for `ranger` doesn't mention cross-compilation anywhere. Host and build architecture flags are set in the nixpkgs builder scripts instead, which are shared across packages.

That is my _rough_ understanding of it as a user of nixpkgs cross-compilation features, anyway.
