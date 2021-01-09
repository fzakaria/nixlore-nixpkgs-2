From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 14:17:38 +0000
Message-ID: <108562.rc554432190@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554432190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -59,6 +61,8 @@
>  }:
>  
>  let
> +  self = pkgs.octave;

Although we wish to use `pkgs` which is usually discouraged, here I think you can use:

```nix
let
  octavePackages = import ..../octave-packages.nix {
    inherit self;
    # OR:
    octave = self;
    # ...
  };
  self = stdenv.mkDerivation {
    # ...
    passthru = {
      # ...
      pkgs = octavePackages;
      # ...
    };
    # ...
  };
in self
```

And you'll use `pkgs` a bit less extensively. I don't know if it's that important, it's a matter of personal style I think, so you don't have to do this. FYI there's https://github.com/NixOS/rfcs/pull/83 were we discuss a bit how to compose packages sets in general in Nixpkgs.
