From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyelftools: 0.26 -> unstable-09-23
Date: Thu, 01 Oct 2020 17:13:45 +0000
Message-ID: <99202.rc498397883@nixpkgs.nixlore.dev>
In-Reply-To: <99202.patch.bfa1a7d80ed6@nixpkgs.nixlore.dev>
References: <99202@nixpkgs.nixlore.dev> <99202.patch.bfa1a7d80ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99202#discussion_r498397883
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -1,31 +1,34 @@
> [...]
> +    rev = "ab84e68837113b2d700ad379d94c1dd4a73125ea";
> +    sha256 = "sha256-O7l1kj0k8bOSOtZJVzS674oVnM+X3oP00Ybs0qjb64Q=";
>    };
>  
> +  doCheck = stdenv.is64bit;
> +
>    checkPhase = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" test/external_tools/readelf

the other option would be to use nixpkgs readelf tool
```suggestion
    # use nixpkgs readelf to avoid platform/architecture differences
    rm test/external_tools/readelf
    ln -s ${binutils}/bin/readelf test/external_tools/readelf
```

not sure what your preference would be.

Although, if the tests don't allow for architecture or platform changes, then the tests would be worthless...
