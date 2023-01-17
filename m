From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cdo_not_know_how_to_unpack_source_archive=E2=80=9D_?= =?utf-8?q?when_trying_to_overlay_python_package_(numpy).?=
Date: Tue, 17 Jan 2023 08:35:34 +0000
Message-ID: <211083.c1385023511@nixpkgs.nixlore.dev>
In-Reply-To: <211083@nixpkgs.nixlore.dev>
References: <211083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211083#issuecomment-1385023511
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok sorry, my mistake indeed adding unzip fixed the bug. I'll leave all the code here for reference.
```nix
with (import <nixpkgs> {}); let
  packageOverrides = self: super: {
    numpy = super.numpy.overrideAttrs (oldAttrs: rec {
      pname = "numpy";
      version = "1.19.0";
      doCheck = false;
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [pkgs.unzip];
      src = super.fetchPypi {
        inherit pname version;
        extension = "zip";
        sha256 = "sha256-dnZsyA1hKHUAdTeNO7eBLPFGQVvSm1iGFvcslDwA1Zg=";
      };
    });
  };

  python3-overriden = pkgs.python3.override {
    inherit packageOverrides;
  };

  python-ml = python-packages:
    with python-packages; [
      numpy
    ];
  python-ml-shell = python3-overriden.withPackages python-ml;
in
  pkgs.mkShell {
    buildInputs = [
      python-ml-shell
    ];
  }

```
