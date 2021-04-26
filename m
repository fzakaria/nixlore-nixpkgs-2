From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.cargo-watch fails to compile on macOS Catalina
Date: Mon, 26 Apr 2021 02:59:33 +0000
Message-ID: <120688.c826467747@nixpkgs.nixlore.dev>
In-Reply-To: <120688@nixpkgs.nixlore.dev>
References: <120688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120688#issuecomment-826467747
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried upgrading `cargo-watch` to the new [`v7.7.0`](https://github.com/passcod/cargo-watch/releases) with this derivation:

```nix
{ stdenv, lib, fetchFromGitHub
, rust, rustPlatform
# darwin dependencies
, CoreServices }:

rustPlatform.buildRustPackage rec {
  pname = "cargo-watch";
  version = "7.7.0";

  src = fetchFromGitHub {
    owner = "passcod";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-z4FG69kJxCbkGn+k/bl9N2fYgp2NcYQjaNXC4m4pX4c=";
  };

  cargoSha256 = "sha256-mD8ZYEZJnsgl18MXE+P3NU/zhKm8zGkFj0PV0qjCfFw=";

  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices];

  # `test with_cargo` tries to call cargo-watch as a cargo subcommand
  # (calling cargo-watch with command `cargo watch`)
  preCheck = ''
    export PATH="$(pwd)/target/${rust.toRustTarget stdenv.hostPlatform}/release:$PATH"
  '';

  meta = with lib; {
    description = "A Cargo subcommand for watching over Cargo project's source";
    homepage = "https://github.com/passcod/cargo-watch";
    license = licenses.cc0;
    maintainers = with maintainers; [ xrelkd ivan ];
  };
}
```

with no luck (the same `liconv` error), and I also tried `libiconv` with `v7.7.0`, as well:

```nix
{ stdenv, lib, fetchFromGitHub
, rust, rustPlatform
# darwin dependencies
, CoreServices, libiconv }:

rustPlatform.buildRustPackage rec {
  pname = "cargo-watch";
  version = "7.7.0";

  src = fetchFromGitHub {
    owner = "passcod";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-z4FG69kJxCbkGn+k/bl9N2fYgp2NcYQjaNXC4m4pX4c=";
  };

  cargoSha256 = "sha256-mD8ZYEZJnsgl18MXE+P3NU/zhKm8zGkFj0PV0qjCfFw=";

  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices libiconv ];

  # `test with_cargo` tries to call cargo-watch as a cargo subcommand
  # (calling cargo-watch with command `cargo watch`)
  preCheck = ''
    export PATH="$(pwd)/target/${rust.toRustTarget stdenv.hostPlatform}/release:$PATH"
  '';

  meta = with lib; {
    description = "A Cargo subcommand for watching over Cargo project's source";
    homepage = "https://github.com/passcod/cargo-watch";
    license = licenses.cc0;
    maintainers = with maintainers; [ xrelkd ivan ];
  };
}
```

but I got the same snapshot test failures.
