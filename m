From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] python39Packages: recurseintoAttrs for package set
Date: Tue, 17 Nov 2020 19:57:58 +0000
Message-ID: <103360.c729167150@nixpkgs.nixlore.dev>
In-Reply-To: <103360@nixpkgs.nixlore.dev>
References: <103360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103360#issuecomment-729167150
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Here were some changes I needed to make via overlays to get the packages I use to build with python39.
```
let
  unstableTarball = fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/204f52ce65513c0448a283959902fb166adc39f5.tar.gz";
  pkgs = import <nixpkgs> { };
  unstable = import unstableTarball {
    overlays = [
      (self: super: {
        pythonOverrides = python-self: python-super: {

          # Boto doesn't work with python3.9
          boto = python-super.boto3;
          moto = python-super.moto.overrideAttrs( x: {
            # Don't make moto require boto, since boto doesn't work with python3.9
            prePatch = ''
                substituteInPlace setup.py --replace "boto>=2.36.0" ""
            '';
          });
          # pull pyflakes from master
          pyflakes = python-super.pyflakes.overrideAttrs (x: {
            src = super.fetchFromGitHub {
              owner = "PyCQA";
              repo = "pyflakes";
              rev = "26cf0631fe89f61d5b0ef8d6949676f051e35796";
              sha256 = "sha256-F/dQpM7j/MOHOpteUten2ttK78lvwMMmNVOpAFo2gPk=";
            };
          });
        };
        python39 =
          super.python39.override { packageOverrides = self.pythonOverrides; };
      })
    ];
  };
...
```
