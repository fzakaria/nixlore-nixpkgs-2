From: "ooliver1" <ooliver1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eludris: init at 0.3.3
Date: Fri, 17 Mar 2023 20:19:15 +0000
Message-ID: <220556.c1474365260@nixpkgs.nixlore.dev>
In-Reply-To: <220556@nixpkgs.nixlore.dev>
References: <220556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220556#issuecomment-1474365260
X-GitHub-Login: ooliver1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to get that working
```nix
{ lib
, fetchFromGitHub
, rustPlatform
, openssl
, pkg-config
, stdenv
, Security
}:

rustPlatform.buildRustPackage rec {
  pname = "eludris";
  version = "0.3.2";

  src = fetchFromGitHub {
    owner = "eludris";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-PZmKSMdPXK5f/gr1xzIFbFS3KcUWsK9X0psErSoPgII=";
  };

  cargoHash = "sha256-NkfWwnRez0ym/BbUg3qGD4F+IGmH7DgrpUtfM+YP5jM=";

  cargoBuildFlags = [ "-p eludris" ];
  cargoTestFlags = [ "-p eludris" ];
  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
  nativeBuildInputs = [ pkg-config ];

  meta = with lib; {
    description = "A simple CLI to help you with setting up and managing your Eludris instance";
    homepage = "https://github.com/eludris/eludris/tree/main/cli";
    license = licenses.mit;
    maintainers = with maintainers; [ ooliver1 ];
  };
}
```
```
error: Function called without required argument "Security" at /.../nixpkgs/pkgs/tools/misc/eludris/default.nix:7
```
