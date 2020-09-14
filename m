From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 21:10:35 +0000
Message-ID: <97996.c692316381@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692316381
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mvnetbiz the standard way of doing this is overriding the package set to create a custom python installation with the version that you want. See for example https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/prospector/default.nix.

That is, for ``mysql_workbench.nix``, you add something like 
```
let
  py2 = python2.override {
    packageOverrides = self: super:
      bcrypt = super.bcrypt.overridePythonAttrs(oldAttrs: rec {
        version = "3.1.X";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "...";
        };
        disabled = false;
      };
    });
  };
in
  ...
