From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Mon, 09 Oct 2023 20:21:19 +0000
Message-ID: <260025.c1753713247@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1753713247
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making some progress but some help would be appreciated, am a newbie and this is my first package.

The easy part: build the rust binary using `rustPlatform.buildRustPackage`.

The hard part: This project has a `ui` directory with a nodejs static site. The static site gets built into `ui/build` which is then embedded into the final binary using `rust-embed`. In my progress below, I simply do `pnpm install` in the `preBuild` script. But I forgot about turning sandbox on. I'm guessing this wouldn't work in a sandbox because it's fetching dependencies at build time. How would I go about building the `pnpm` package first, and sticking the build output into the source directory of the main rust project?

This is what I have come up with so far:
```nix
{ lib
, stdenv
, rustPlatform
, fetchFromGitHub
, CoreServices
, nodePackages
}:
rustPlatform.buildRustPackage rec {
  pname = "cooklang-chef";
  version = "0.7.0";

  src = fetchFromGitHub {
    owner = "Zheoni";
    repo = pname;
    rev = "refs/tags/v${version}";
    hash = "sha256-UYJEDXG0pO3onL8NbrZadLQ1Wx/AWWW7unU/2hByW4k=";
  };

  cargoHash = "sha256-rsKzzmHEwiCnxyGzOstRYuwHwDrDwdVDQjK5b2WuTQo=";

  nativeBuildInputs = [
    nodePackages.pnpm
  ];

  buildInputs = lib.optionals stdenv.isDarwin [
    CoreServices
  ];


  # cooklang-chef uses rust-embed to embed the build outputs in ./ui/build
  # into the final rust binary. So we must build ./ui first.
  preBuild = ''
    pwd
    pushd ui
    pnpm install
    pnpm run build
    popd
  '';

  meta = with lib; {
    description = "A CLI to manage cooklang recipes";
    homepage = "https://github.com/Zheoni/cooklang-chef";
    license = licenses.mit;
    maintainers = with maintainers; [ emilioz ];
  };
}

```
