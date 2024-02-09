From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi 2.0.21: python plugin doesn't work
Date: Fri, 09 Feb 2024 09:48:44 +0000
Message-ID: <240391.c1935619248@nixpkgs.nixlore.dev>
In-Reply-To: <240391@nixpkgs.nixlore.dev>
References: <240391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240391#issuecomment-1935619248
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried with the latest uwsgi `2.0.24` as an overlay:

```nix
        final: prev: {
          uwsgi =
            ((import nixpkgs-unstable {inherit (prev.stdenv) system;}).uwsgi.override {
              plugins = ["python3"];
            })
            .overrideAttrs (old: rec {
              version = "2.0.24";
              src = prev.fetchFromGitHub {
                inherit (old.src) owner repo;
                inherit version;
                rev = version;
                hash = "sha256-KVzIp2rKCpF6aXhhu+6nw7q8Pnx/0+HD23mmYmVFPSA=";
              };
            });
        };
```

I'm still seeing no python plugin; inside a `nix develop` shell:

```bash
$ uwsgi --version
2.0.24
$ uwsgi --list-plugins 2>&1 | rg -i python
$
```

The easiest path forward seems to be moving the affected project to gunicorn.
