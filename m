From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose_1 - (python import) no module named 'compose'
Date: Sat, 18 Feb 2023 21:56:55 +0000
Message-ID: <216671.c1435777680@nixpkgs.nixlore.dev>
In-Reply-To: <216671@nixpkgs.nixlore.dev>
References: <216671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216671#issuecomment-1435777680
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building just the docker-compose module itself (not the "binary") with the following

```console
  (python39.withPackages (ps: with ps; [
    ...

    (
      buildPythonPackage rec {
        pname = "docker-compose";
        version = "1.29.2";
        src = fetchPypi {
          inherit pname version;
          sha256 = "sha256-TIzZ0h0jdBJ5PRi9MxEASe6a+Nqz/iwhO70HM5WbCbc=";
        };
        doCheck = false;
        propagatedBuildInputs = [
          #pkgs.python3Packages.docker
          #pkgs.python3Packages.python-dotenv
          #pkgs.python3Packages.dockerpty
          #pkgs.python3Packages.jsonschema_3
          #pkgs.python3Packages.setuptools

          pkgs.pkgs-pyyaml5.python39Packages.docker
          pkgs.pkgs-pyyaml5.python39Packages.python-dotenv
          pkgs.pkgs-pyyaml5.python39Packages.dockerpty
          pkgs.pkgs-pyyaml5.python39Packages.jsonschema
          pkgs.pkgs-pyyaml5.python39Packages.setuptools
          pkgs.pkgs-pyyaml5.python39Packages.pyyaml
        ];
      }
    )

  ]))
```

I kept adding deps until I ran into pyyaml needing to be older than what's in 22.11.   So, I set up an additional input in my flake tracking nixpkgs when it still existed.  It took about 6 hours to build on a beefy ec2 instance, but still ran into an error (which I unfortunately didn't record).
