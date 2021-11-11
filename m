From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go test broken, cannot find crt1.o and crti.o
Date: Thu, 11 Nov 2021 10:52:52 +0000
Message-ID: <115205.c966202203@nixpkgs.nixlore.dev>
In-Reply-To: <115205@nixpkgs.nixlore.dev>
References: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205#issuecomment-966202203
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it isn't practical to disable CGO as some projects depend on being able to compile CGO.

I've had good luck with placing this in `shell.nix`:
```nix
with import <nixpkgs> { };
pkgs.mkShell {
  buildInputs = [
    pkgs.go
    pkgs.gcc
  ];
}
```
And entering that environment using `nix-shell`
