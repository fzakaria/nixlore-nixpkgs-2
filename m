From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.oldest-supported-numpy: fix numpy dependency
Date: Sat, 26 Aug 2023 20:21:45 +0000
Message-ID: <251559.c1694495155@nixpkgs.nixlore.dev>
In-Reply-To: <251559@nixpkgs.nixlore.dev>
References: <251559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251559#issuecomment-1694495155
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for running nixpkgs-review for me. I took a look based on the [latest evaluation](https://hydra.nixos.org/eval/1798815) on `master` and took the following notes:

- easyocr: [failure](https://hydra.nixos.org/build/232810766) is related to protobuf update in the last staging cycle
- intensity-normalization: [failure](https://hydra.nixos.org/build/232810740) is in scikit-fuzzy related to an earlier numpy update
- pgadmin4: fails because of python310Packages.psycopg
- pgadmin4-desktopmode: fails because of python310Packages.psycopg
- pgcli: fails because of python310Packages.psycopg
- python310Packages.asdf: [failure](https://hydra.nixos.org/build/232703339) looks related to an earlier jsonschema update
- python310Packages.astroquery: fails because of python310Packages.pyvo
- python310Packages.opensfm: [failure](https://hydra.nixos.org/build/232796365) since March of this year, looks related to numpy usage
- python310Packages.pgspecial: fails because of python310Packages.psycopg
- python310Packages.pgvector: fails because of python310Packages.psycopg
- python310Packages.psycopg: [failure](https://hydra.nixos.org/build/232801418) looks like a timing-related test, not sure if it's legitimate
- python310Packages.pyosmium: [failure](https://hydra.nixos.org/build/232326815) looks related to pybind11, but I don't know why
- python310Packages.pyvo: [failure](https://hydra.nixos.org/build/232800722) due to a failed test (related to some leap second file being expired). unsure why
- python310Packages.spectral-cube: [failure](https://hydra.nixos.org/build/232811782) is an ImportPathMismatchError. I'm not sure but I wonder if it's related to an earlier pytest update
- worldengine-cli: [failure](https://hydra.nixos.org/build/232811330) is due to a gdal test failure, unsure why. on other architectures, [failure](https://hydra.nixos.org/build/232811092) is related to improper usage of numpy
- python311Packages.mayavi: [failure](https://hydra.nixos.org/build/232820356) looks like the C extension doesn't support Python 3.11

Nothing looks related to this change (the numpy failures will exist with or without this since currently packages that consume oldest-supported-numpy need to explicitly include numpy already in order to satisfy the dependency).

I don't have a working x86_64-linux machine or VM right now, so we can ask CI to see what's going on with the rest:

@ofborg build python310Packages.energyflow python311Packages.energyflow
@ofborg build python311Packages.caffeWithCuda
@ofborg build python310Packages.qcodes python311Packages.qcodes
@ofborg build python310Packages.qcodes-loop python311Packages.qcodes-loop
@ofborg build python310Packages.qcodes-contrib-drivers python311Packages.qcodes-contrib-drivers
