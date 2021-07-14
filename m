From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: darwin: apple silicon: linker fails with 'mktemp: illegal option -- p'
Date: Wed, 14 Jul 2021 09:48:31 +0000
Message-ID: <130132.c879754484@nixpkgs.nixlore.dev>
In-Reply-To: <130132@nixpkgs.nixlore.dev>
References: <130132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130132#issuecomment-879754484
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is likely coming from https://github.com/NixOS/nixpkgs/blob/ae7c092d881646aa1a17a9e6e140835fa866c41a/pkgs/os-specific/darwin/signing-utils/utils.sh#L13

During nix-builds it will use mktemp from stdenv's GNU coreutils, but standalone like this it will get `mktemp` from the environment.
