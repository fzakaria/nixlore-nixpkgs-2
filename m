From: "SimonBaars" <SimonBaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Wed, 19 Mar 2025 20:36:06 +0000
Message-ID: <144126.c2738044627@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-2738044627
X-GitHub-Login: SimonBaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the fix from this thread worked for us: https://discourse.nixos.org/t/statically-linked-mingw-binaries/38395/3

Eg, adding the following to the build block (`pkgs.pkgsCross.mingwW64.stdenv.mkDerivation`):

```
        buildInputs = [
          (pkgs.pkgsCross.mingwW64.windows.mcfgthreads.overrideAttrs {
            dontDisableStatic = true;
          })
        ];
```
