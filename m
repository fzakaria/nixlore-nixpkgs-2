From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging pdfsizeopt
Date: Tue, 08 Jun 2021 22:38:41 +0000
Message-ID: <93334.c857228212@nixpkgs.nixlore.dev>
In-Reply-To: <93334@nixpkgs.nixlore.dev>
References: <93334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93334#issuecomment-857228212
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to open a PR, you can use this:
```nix
{ stdenv, fetchurl, fetchzip, makeWrapper }:

let
  rev = "33ec5e5c637fc8967d6d238dfdaf8c55605efe83";
in
stdenv.mkDerivation {
  pname = "pdfsizeopt-bin";
  version = "unstable-2019-05-27";

  src = fetchurl {
    url = "https://raw.githubusercontent.com/pts/pdfsizeopt/${rev}/pdfsizeopt.single";
    hash = "sha256-NY0rMuY7ik5+M4xaeUA53gh4PqLI3c0FiCzWI7LT5z0=";
  };

  deps = fetchzip {
    url = "https://github.com/pts/pdfsizeopt/releases/download/2017-01-24/pdfsizeopt_libexec_linux-v3.tar.gz";
    hash = "sha256-sXR+MhcKrGBlF0KdwQiCNct/iG9PPJT1wvWP/X8O9dA=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    install -Dm755 $src $out/bin/pdfsizeopt
    wrapProgram $out/bin/pdfsizeopt \
      --prefix PATH : "$deps"

    runHook postInstall
  '';
}
```
