From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apsw` fails to build
Date: Thu, 14 Apr 2022 17:52:51 +0000
Message-ID: <167626.c1099468325@nixpkgs.nixlore.dev>
In-Reply-To: <167626@nixpkgs.nixlore.dev>
References: <167626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167626#issuecomment-1099468325
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a workaround for calibre this overlay by Dee (thanks!!)

```nix
nixpkgs.overlays = [
  (overlayFinal: overlayPrev:
    let
      packageOverrides = (pythonFinal: pythonPrev: {
        apsw = pythonPrev.apsw.overridePythonAttrs (oldAttrs: {
          version = "3.38.1-r1";
          src = overlayPrev.fetchFromGitHub {
            owner = "rogerbinns";
            repo = "apsw";
            rev = "3.38.1-r1";
            sha256 = "sha256-pbb6wCu1T1mPlgoydB1Y1AKv+kToGkdVUjiom2vTqf4=";
          };
          checkInputs = [];
          # Project uses custom test setup to exclude some tests by default, so using pytest
          # requires more maintenance
          # https://github.com/rogerbinns/apsw/issues/335
          checkPhase = ''
          python tests.py
        '';
          pytestFlagsArray = [];
          disabledTests = [];
        });
      });
      python' = overlayPrev.python3.override { inherit packageOverrides; };
    in {
      calibre = overlayPrev.calibre.override { python3Packages = python'.pkgs; };
    }
  )
];
```
