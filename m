From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both latest version and LTS version of QGis
Date: Wed, 08 Dec 2021 00:21:30 +0000
Message-ID: <148213.c988369783@nixpkgs.nixlore.dev>
In-Reply-To: <148213@nixpkgs.nixlore.dev>
References: <148213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148213#issuecomment-988369783
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mpickering 

Thanks for working on this! I started looking into having qgis-3.22.1 working, and did it only locally (actually, this was more an assessment of what should be done). This only includes qtlocation support in pyqt and version bump in qgis, so your branch is far ahead!

I just glanced at your branch (I am unfortunately quite busy ATM), and here are the few remarks I would have:

- I fill that the wrapper should not have to handle grass. It should be enabled directly in the unwraped derivation, and obey the `withGrass` parameter.  The wrapper (as it is) is mainly used so users can have a QGis with any python dependency they want without recompiling all the c++ code.
- I am not sure we need to introduce `pyqt5_with_qtlocation` in pythonPackages.  It is possible to do a local override in the QGis derivation with something like:

```nix
{}:
let
  localPython3Packages = python3Packages.python.override {
    packageOverrides = self: super: {
        pyqt5 = super.pyqt5.override { withLocation = true; };
    }
  };
  pythonBuildInputs = with localPython3Packages; [ ... ];
in ... {

   passthru = {
    inherit pythonBuildInputs;
    python3Packages = localPython3Packages;
  };
  
} 
```

What do you think?
