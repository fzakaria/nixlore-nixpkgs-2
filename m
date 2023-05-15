From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkvm: init at ...
Date: Mon, 15 May 2023 07:35:15 +0000
Message-ID: <108288.c1547336749@nixpkgs.nixlore.dev>
In-Reply-To: <108288@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288#issuecomment-1547336749
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens , you should probably move this into `os-specific`, but otherwise this works:

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, libevdev
, openssl
, llvmPackages
, linuxHeaders
}:

rustPlatform.buildRustPackage rec {
  pname = "rkvm";
  version = "0.3.3";

  src = fetchFromGitHub {
    owner = "htrefil";
    repo = "rkvm";
    rev = version;
    hash = "sha256-2cp6qtONyZHPGjLPXXEXNjyEqmqMTnvL1vKTTzg2Yek=";
  };

  cargoHash = "sha256-7oOJEq47Z4uKEE2BW9rR4qCETy9x89En8xJN5WjGGxA=";

  nativeBuildInputs = [ llvmPackages.clang pkg-config ];

  buildInputs = [ libevdev openssl linuxHeaders ];

  LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];

  # The libevdev bindings preserve comments from libev, some of which
  # contain indentation which Cargo tries to interpret as doc tests.
  doCheck = false;

  meta = with lib; {
    description = "Virtual KVM switch for Linux machines";
    homepage = "https://github.com/htrefil/rkvm";
    license = licenses.mit;
    maintainers = with maintainers; [ colemickens ];
    platforms = platforms.linux;
  };
}
```
