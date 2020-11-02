From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose leaks python in PATH
Date: Mon, 02 Nov 2020 17:40:52 +0000
Message-ID: <102468.c720621747@nixpkgs.nixlore.dev>
In-Reply-To: <102468@nixpkgs.nixlore.dev>
References: <102468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102468#issuecomment-720621747
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker-compose is built using `buildPythonApplication`, I'd expect that it would create a wrapper script launching the app with the right PATH so it wouldn't leak Python.

The problem isn't reproducible if I take the docker-compose out of latest unstable (at moment of writing: flake `github:NixOS/nixpkgs-channels/84d74ae9c9cbed73274b8e4e00be14688ffc93fe`), but it is reproducible if I take python out of latest Nixpkgs and docker-compose out of the tarball provided, which leads me to think that the commit mentioned in the URL of the tarball needs to be investigated.

The command I got to reproduce was:
```nix
nix develop --impure --expr 'with (builtins.getFlake "nixpkgs/84d74ae9c9cbed73274b8e4e00be14688ffc93fe").legacyPackages.x86_64-linux; mkShell {
  buildInputs = [
    (import (fetchTarball {
      url = "https://github.com/nixos/nixpkgs/archive/3223730c3d202f34f3833e37caeab875c85621a6.tar.gz";
      sha256 = "05z9lfm3sz8c4ffah5xhc1gcv52b7dhkzmby4lmla7dpq4zsj3gm";
    }) { localSystem = { system = builtins.currentSystem; }; }).docker-compose
    (python3.withPackages (p: [p.pygit2]))
  ];
}' -c python3 -c "import pygit2"
```
The import fails, therefore confirming that Python from the mkShell is overshadowed by Python from docker-compose.
