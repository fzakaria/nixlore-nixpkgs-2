From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk_11_0.stdenv: Libsystem is taken from the old SDK stdenv
Date: Sun, 15 Jan 2023 15:19:17 +0000
Message-ID: <210923.c1383178231@nixpkgs.nixlore.dev>
In-Reply-To: <210923@nixpkgs.nixlore.dev>
References: <210923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210923#issuecomment-1383178231
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank found out that this was caused by having buildPackages.stdenv.cc in `depsBuildBuild` which apparently is a common pattern in cross-compilation: https://github.com/NixOS/nixpkgs/pull/210894#discussion_r1070612908
