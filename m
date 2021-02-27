From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Sat, 27 Feb 2021 22:45:02 +0000
Message-ID: <112276.c787199242@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-787199242
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it looks like commit https://github.com/NixOS/nixpkgs/pull/112276/commits/e8993319724901f132dd4ed997f5383c4a482940 broke evaluation for cross android stdenv, by causing infinite recursion.

Can be reproduced with:
`nix-instantiate -A pkgsCross.aarch64-android-prebuilt.stdenv`
`nix-instantiate -A pkgsCross.armv7a-android-prebuilt.stdenv`

Edit: actually, no worries, I think this will be fixed by https://github.com/NixOS/nixpkgs/pull/113122
