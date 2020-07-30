From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Thu, 30 Jul 2020 13:53:13 +0000
Message-ID: <94125.r458347837@nixpkgs.nixlore.dev>
In-Reply-To: <94125@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#pullrequestreview-458347837
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Getting there!

You should import the needed dependencies right away instead of the whole `pkgs` set, this'll make it much easier to override specific dependencies and is generally how packages are written. You can also skip the `configurePhase` with `dontConfigure` if there's nothing to be configured.

```nix
{ stdenv, lib, fetchFromGitHub
, python3, optipng, zopfli, pngquant, imagemagick, which
}:

let
  python = python3.withPackages (ps: with ps; [
    fonttools nototools
  ]);
in
stdenv.mkDerivation rec {

  src = fetchFromGitHub {
  };

  dontConfigure = true;

  nativeBuildInputs = [ python optipng pngquant imagemagick which ];
}
```
etcetc.

There's also a code formatter specifically for nixpkgs - `nixpkgs-fmt`. Might be a good practice to run it on your derivation after these changes, I should start doing this more too.

Lastly, please squash the commits down and make sure they follow the contribution guidelines. Then it's all OK in my eyes.

```
maintainers: add btwiusegentoo
apple-color-emoji: init at unstable-2020-04-13
```
