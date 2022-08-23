From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP SurrealDB package and service #187973 [Help Wanted]
Date: Tue, 23 Aug 2022 11:40:46 +0000
Message-ID: <187990.c1223947200@nixpkgs.nixlore.dev>
In-Reply-To: <187990@nixpkgs.nixlore.dev>
References: <187990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187990#issuecomment-1223947200
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build the package from source but seems like it is failing at a `cmake` step inside a vendored dependency

```nix 
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  openssl,
  pkg-config,
  protobuf,
  cmake,
}:
rustPlatform.buildRustPackage rec {
  pname = "surrealdb";
  version = "1.0.0-beta.6";

  src = fetchFromGitHub {
    owner = "surrealdb";
    repo = pname;
    # rev = "v${version}";
    rev = "201406b7b3e3f9730af27e198604101b952be051";
    sha256 = "sha256-Bd5sGHF5kcbNUkVm5ooQmKTW/kfpoDxyoWohpSCdc8w=";
  };

  cargoSha256 = "sha256-kMEbt/Nz4cNxP/eO1oZ37yc7y6/SRJ9hA6EhhZyaQuI=";

  OPENSSL_NO_VENDOR = 1;

  buildInputs = [openssl protobuf];
  nativeBuildInputs = [pkg-config cmake];

  RUST_BACKTRACE = 1;

  PROTOC = "${protobuf}/bin/protoc";
  # PROTOBUF_ROOT_DIR =  "${protobuf}";
  # gRPC_PROTOBUF_PROVIDER = "package";

  meta = with lib; {
    description = "A scalable, distributed, collaborative, document-graph database, for the realtime web";
    homepage = "https://github.com/surrealdb/surrealdb";
    # license = licenses.unfree;
    license = licenses.mit; # FIXME
    maintainers = with maintainers; [];
  };
}
```

However, it fails with 

```console
    gRPC_PROTOBUF_PROVIDER is "module" but PROTOBUF_ROOT_DIR is wrong
  ```
  
  Which is due to (IIUC)

https://github.com/grpc/grpc/blob/70d9ccf576f71c13d3399e7c50fdf37048cac3df/CMakeLists.txt#L85-L86
