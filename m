From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not have i686-linux bootstrap binaries for musl libc
Date: Sat, 25 Feb 2023 10:56:48 +0000
Message-ID: <218201.c1445054517@nixpkgs.nixlore.dev>
In-Reply-To: <218201@nixpkgs.nixlore.dev>
References: <218201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218201#issuecomment-1445054517
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collecting information:

`./pkgs/top-level/release.nix`

`pkgsMusl.stdenv = [ "x86_64-linux" "aarch64-linux" ];`

this looks fine

`./pkgs/top-level/stage.nix`

```
    # All packages built with the Musl libc. This will override the
    # default GNU libc on Linux systems. Non-Linux systems are not
    # supported.
    pkgsMusl = if stdenv.hostPlatform.isLinux then nixpkgsFun {
      overlays = [ (self': super': {
        pkgsMusl = super';
      })] ++ overlays;
      ${if stdenv.hostPlatform == stdenv.buildPlatform
        then "localSystem" else "crossSystem"} = {
        parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
      };
    } else throw "Musl libc only supports Linux systems.";
```

maybe here needs to be a check for 64-bit
