From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Thu, 13 Aug 2020 12:10:57 +0000
Message-ID: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: My current knowledge might unfortunately be a bit outdated as I didn't open this issue right away. But `doc/languages-frameworks/rust.section.md` currently only mentions `cargoPatches` which IMO isn't suitable to add a large `Cargo.lock` file (at least without a function that can transform a file from `fetchurl` to a patch that adds the file).

With the current implementation it IIRC isn't possible to provide `Cargo.lock` during the patch phase as it is already used before to fetch the dependencies. To work around this a more verbose and inefficient workaround is required, e.g.:

```nix
  src = stdenv.mkDerivation rec {
    name = "${pname}-source-${version}";

    src = fetchFromGitHub {
      owner = "lu-zero";
      repo = pname;
      rev = "v${version}";
      sha256 = "0n52xh4qg12bvvp2dgx5wfj5f31qijdqahasa3qfa3c3aqq7cvvg";
    };
    cargoLock = fetchurl {
      url = "https://github.com/lu-zero/${pname}/releases/download/v${version}/Cargo.lock";
      sha256 = "0296187hsaxxmqhsrrva4qf313jwh3z08j1vxcbislxdq8xg32qb";
    };

    installPhase = ''
      mkdir -p $out
      cp -R ./* $out/
      cp ${cargoLock} $out/Cargo.lock
    '';
  };
```

(See #91050 for the complete example.)

It would be nice if one could instead do something like passing `cargoLock` to `buildRustPackage` (with `cargoLock` e.g. defaulting to `null` -> use `./Cargo.lock` / don't override it):

```nix
    src = fetchFromGitHub {
      owner = "lu-zero";
      repo = pname;
      rev = "v${version}";
      sha256 = "0n52xh4qg12bvvp2dgx5wfj5f31qijdqahasa3qfa3c3aqq7cvvg";
    };
    cargoLock = fetchurl {
      url = "https://github.com/lu-zero/${pname}/releases/download/v${version}/Cargo.lock";
      sha256 = "0296187hsaxxmqhsrrva4qf313jwh3z08j1vxcbislxdq8xg32qb";
    };
```

Or providing `Cargo.lock` during the unpack or patch phases (`postUnpack`, `prePatch`, `postPatch`), e.g. (using `let cargoLock = ...; in ...`):

```nix
  postUnpack = ''
    cp ${cargoLock} .
  '';
```

What do you think? Am I missing something?

cc @Mic92 @wizeman @bhipple @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95331
