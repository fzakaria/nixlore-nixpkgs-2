From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Tue, 04 Apr 2023 20:21:39 +0000
Message-ID: <209203.c1496555025@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1496555025
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0lol, I'm trying to get the pending `fetchNpmDeps`-related and `buildNpmPackage`-related PRs merged in the next few days, so this will need those first

I've copied the work-in-progress derivation I was testing with below. It still needs some work though (also I apologize this all has taken so much time... thank you for letting us use it to iron out our tooling bugs though!)

notesnook.nix
```nix
{ lib
, buildNpmPackage
, fetchFromGitHub
, buildPackages
, nodePackages
, pkg-config
, python3
, libsecret
}:

buildNpmPackage rec {
  pname = "notesnook";
  version = "unstable-2023-03-10";

  src = fetchFromGitHub {
    owner = "streetwriters";
    repo = "notesnook";
    rev = "ebc4324ef1651f4371c59d18785eb58ca03d8031";
    hash = "sha256-aQjHLdBdrzdk3UkV/CnxLzaV8hT8NyAANdxEpTKvn8c=";
  };

  sourceRoot = "source/apps/web";

  npmDepsHash = "sha256-fPBYW67TDNMglTbNOpEnHWVo83YDsKHMrBS54MnGWig=";
  npmFlags = [ "--verbose" ];
  makeCacheWritable = true;

  REACT_APP_GIT_HASH = lib.substring 0 9 src.rev;

  nativeBuildInputs = [
    pkg-config
    python3
    nodePackages.patch-package
  ];

  buildInputs = [
    libsecret
  ];

  postPatch = ''
    # deal with lerna workspace packages without lerna
    sed -i package.json \
      -e 's|"@notesnook/desktop":\s*"\*"|"@notesnook/desktop": "file:desktop"|' \
      -e 's|"@notesnook/web-clipper":\s*"\*"|"@notesnook/web-clipper": "file:../../packages/clipper"|' \
      -e 's|"@notesnook/\([^"]*\)":\s*"\*"|"@notesnook/\1": "file:../../packages/\1"|'
    HOME=$TMPDIR ${lib.getBin buildPackages.nodejs}/bin/npm install --package-lock-only --ignore-scripts

    # avoid npx call and use command from native build input
    substituteInPlace ../../packages/editor/package.json --replace 'npx patch-package' 'patch-package'

    # no git hash in build dir so inject one
    substituteInPlace .env-cmdrc.js --replace 'execSync("git rev-parse --short HEAD").toString().trim()' 'process.env.REACT_APP_GIT_HASH'
  '';

  meta = with lib; {
    description = "A fully open source & end-to-end encrypted note taking alternative to Evernote";
    longDescription = ''
      Notesnook is a free (as in speech) & open source note taking app
      focused on user privacy & ease of use. To ensure zero knowledge
      principles, Notesnook encrypts everything on your device using
      XChaCha20-Poly1305 & Argon2.
    '';
    homepage = "https://notesnook.com";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ j0lol ];
  };
}
```
