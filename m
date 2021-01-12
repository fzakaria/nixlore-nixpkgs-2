From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-format from clang overrides clang-format from clang-tools on macOS
Date: Tue, 12 Jan 2021 16:10:35 +0000
Message-ID: <109116.c758762745@nixpkgs.nixlore.dev>
In-Reply-To: <109116@nixpkgs.nixlore.dev>
References: <109116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109116#issuecomment-758762745
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs ? import <nixpkgs> {} }:
  
with pkgs;

mkShell.override { stdenv = stdenvNoCC; } {
  buildInputs = [ clang-tools which stdenv.cc ];
}
```
```
# nix-shell --run "which clang-format; which clang" --pure
/nix/store/61c4ll3a7sakb8l8nc7899wgy1cwv18i-clang-tools-11.0.0/bin/clang-format
/nix/store/q6la7x65vy350bawxkxmnhcvi0vhqmyh-clang-wrapper-7.1.0/bin/clang
```
