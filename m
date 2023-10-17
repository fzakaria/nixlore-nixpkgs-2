From: "xiro-codes" <xiro-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: spamton-shimeji
Date: Tue, 17 Oct 2023 22:28:27 +0000
Message-ID: <259667.c1767291470@nixpkgs.nixlore.dev>
In-Reply-To: <259667@nixpkgs.nixlore.dev>
References: <259667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259667#issuecomment-1767291470
X-GitHub-Login: xiro-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cant package it but this makes it run in a shell. java -jar Shimeji.jar
```
{
  description = "A very basic flake";

  outputs = { self, nixpkgs }: let
    pkgs = import nixpkgs {system = "x86_64-linux";};
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      packages = with pkgs; [openjdk8-bootstrap ant];
      LD_LIBRARY_PATH = (pkgs.lib.makeLibraryPath [
        pkgs.xorg.libX11
        pkgs.xorg.libXrender
      ]) + ":${pkgs.openjdk8-bootstrap}/lib/amd64";
    };
  };
}
```
