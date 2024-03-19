From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: librime-octagram
Date: Tue, 19 Mar 2024 05:51:09 +0000
Message-ID: <231458.c2005831771@nixpkgs.nixlore.dev>
In-Reply-To: <231458@nixpkgs.nixlore.dev>
References: <231458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231458#issuecomment-2005831771
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can do something like this:

```nix
    nixpkgs.overlays = [
      (final: prev: {
        librime = prev.librime.override {
          plugins =
            [
              (pkgs.stdenv.mkDerivation rec {
                name = "librime-lua";
                src = inputs.librime-lua;
                version = src.rev;
                propagatedBuildInputs = with pkgs; [ lua ];
                installPhase = ''
                  mkdir -p $out
                  cp -r * $out
                '';
              })
            ];
        };
      })
    ];
```

but iirc I got some issues compiling octagram, so it may require some patching or version update?
