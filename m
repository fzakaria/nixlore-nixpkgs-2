From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Wed, 21 Jul 2021 13:46:28 +0000
Message-ID: <130785.c884202893@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-884202893
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't manage to build main because of dependency constraints and I got lost in the weeds.

This is as far as I got:

```
self: super:
{ python3 = super.python3.override {
    packageOverrides = pyself: pysuper: {
      tomli = super.callPackage (
        {buildPythonPackage, fetchPypi}:
          buildPythonPackage rec {
            pname = "tomli";
            version = "1.0.4";
            src = fetchPypi {
              sha256 = "0s62r5ar6xjjr722q1nynh36gb533fxxffqil07gsw3mil6hsrxy";
              inherit pname version;
            };
      }) { inherit (pysuper) buildPythonPackage fetchPypi; };
      platformdirs = super.callPackage (
        {buildPythonPackage, fetchPypi}:
          buildPythonPackage rec {
            pname = "platformdirs";
            version = "2.0.2";
            src = fetchPypi {
              sha256 = "1ypw0r5x9wbnzm1ixsps018fzdcnfxwaa8d5pjxkg43x4a0x001v";
              inherit pname version;
            };
            doCheck = false;
      }) { inherit (pysuper) buildPythonPackage fetchPypi; };
      black = super.callPackage (pysuper.black.overridePythonAttrs (oAs: {
        version = "master";
        nativeBuildInputs = oAs.nativeBuildInputs ++ [ super.git ];
        src = super.fetchgit {
          sha256 = "0v5yh6aq7j4kd62wnbixdmql1qpr6snhf04liyby6avq8b0rr8y2";
          url = "https://github.com/psf/black.git";
          rev = "refs/heads/main";
          leaveDotGit = true;
        };
      })) { inherit (pyself) tomli platformdirs; };
    };
  };
}
```

The problem being that black doesn't pick up the other overridden packages and I don't know how to get it to. (Note that the platformdirs dependency *also* has failing tests for me, failing to import "appdirs".)
