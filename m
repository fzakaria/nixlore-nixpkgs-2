From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchhg just started failed with SSL errors?
Date: Sun, 29 Nov 2020 09:42:16 +0000
Message-ID: <105202.c735367494@nixpkgs.nixlore.dev>
In-Reply-To: <105202@nixpkgs.nixlore.dev>
References: <105202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105202#issuecomment-735367494
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for cc-ing me. In case another test case is helpful, here's code that reproduces my CA error:

`backups.nix`:

```
{
  pkgs ? import (builtins.fetchTarball {
    # Commit hash for 20.09 as of 2020-11-22
    url = https://github.com/NixOS/nixpkgs/archive/9da0758c1cd4724cf09fd48fee11413f88c48c8d.tar.gz;
    sha256 = "1n8wy4a5hfrx3fqxlxkwnganb5y1l450v36255jj58j7fkcys6ss";
  })
    {
      config = { allowUnfree = true; };
    }
}:
let
  src = pkgs.fetchdarcs {
    url = "https://hub.darcs.net/rprije/backups";
    rev = "^v0\.2\.0\.1$";
    sha256 = "188vfgv1wpzmjfr6wg1sp82mhaz5d2hpp4rqcy6v0724xn5jk8zz";
  };
in
pkgs.haskellPackages.callPackage "${src}/nix/backups.nix" {}
```

Note that I'm using a recent release of 20.09 stable, not the unstable version described in this ticket.

And the error:

```
$ nix-build ./backups.nix --no-out-link
building '/nix/store/m9ns0p6s0wpnmizlc68hjgbrm9k6ngv3-fetchdarcs.drv'...
getting https://hub.darcs.net/rprije/backups  (tag ^v0.2.0.1$)  into /nix/store/vanp4bcj40aw788wk8in3i2i2z2xajra-fetchdarcs
Not a repository: https://hub.darcs.net/rprije/backups (Error getting "https://hub.darcs.net/rprije/backups/_darcs/inventory": InternalException (HandshakeFailed (Error_Protocol ("certificate has unknown CA",True,UnknownCa))))
builder for '/nix/store/m9ns0p6s0wpnmizlc68hjgbrm9k6ngv3-fetchdarcs.drv' failed with exit code 2
error: build of '/nix/store/m9ns0p6s0wpnmizlc68hjgbrm9k6ngv3-fetchdarcs.drv' failed
```

The certificate at `hub.darcs.net` appears to be new as of October, but I still expect its Let's Encrypt CA to be recognised as valid. I got lost trying to debug how `cacerts` gets used as a dependency in a nix build environment like this so I don't have much more to offer other than a hunch that `cacerts` itself is fine (since the same `cacerts` seems to work fine in my NixOS system environment) while its use in the build environment is broken somehow.
