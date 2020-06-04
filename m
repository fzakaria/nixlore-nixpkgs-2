From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc10 resolving to gcc 9.3.0
Date: Thu, 04 Jun 2020 21:07:00 +0000
Message-ID: <89500.c639116609@nixpkgs.nixlore.dev>
In-Reply-To: <89500@nixpkgs.nixlore.dev>
References: <89500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89500#issuecomment-639116609
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pure shell contains stdenv and gcc10. But stdenv itself contains gcc9. You must use `gcc10Stdenv` instead of `stdenv`. This cannot be done on the command line only, you must use a file:
```nix
with import <nixpkgs> {};
gcc10Stdenv.mkDerivation {
name="foo";
buildInputs = [];
}
```
and then `nix-shell thefile.nix`.
