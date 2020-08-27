From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyChromecast: 6.0.0 -> 7.1.0
Date: Thu, 27 Aug 2020 04:01:36 +0000
Message-ID: <92502.c681356049@nixpkgs.nixlore.dev>
In-Reply-To: <92502@nixpkgs.nixlore.dev>
References: <92502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92502#issuecomment-681356049
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those landing here in the future; this gets something built that works:

```nix
final: prev: {
  catt = (prev.catt.overridePythonAttrs (drv: {
    doInstallCheck = false;
  })).override {
    PyChromecast = prev.python3Packages.PyChromecast.overridePythonAttrs (drv: rec {
      version = "6.0.0";
      src = prev.python3Packages.fetchPypi {
        inherit (drv) pname;
        inherit version;
        sha256 = "Fb6q/bFViFeURD2Z+mh6J4fYuti6RA7NoQu3K9bIyBU=";
      };
    });
  };
}
```
