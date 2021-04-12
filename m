From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.weasyprint: broken tests
Date: Mon, 12 Apr 2021 14:25:34 +0000
Message-ID: <118625.c817857750@nixpkgs.nixlore.dev>
In-Reply-To: <118625@nixpkgs.nixlore.dev>
References: <118625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118625#issuecomment-817857750
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, does anyone have a workaround? I've tried the following, but the tests still run.
```nix
nixpkgs.overlays = [
  (final: prev: {
    python = prev.python.override {
      packageOverrides = pythonFinal: pythonPrev: {
        weasyprint = pythonPrev.weasyprint.overrideAttrs (_: {
          doCheck = false;
        });
      };
    };
  })
];
```
