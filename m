From: "aliyss" <aliyss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redis stack
Date: Mon, 13 May 2024 22:59:07 +0000
Message-ID: <195970.c2108943067@nixpkgs.nixlore.dev>
In-Reply-To: <195970@nixpkgs.nixlore.dev>
References: <195970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195970#issuecomment-2108943067
X-GitHub-Login: aliyss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case someone needs to do stuff like load json, here's what I did:

### Build RedisJSON from source

#### Step 1
git clone the repository

#### Step 2
Create a `shell.nix` file inside the repository.
I don't know if this is complete... Works for me, but I have cargo installed system-wide.

Contents:
```nix
{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  buildInputs = with pkgs; [openssl pkg-config cargo rustc rustfmt gcc clippy clang];
  LIBCLANG_PATH = pkgs.lib.makeLibraryPath [pkgs.llvmPackages_latest.libclang.lib];
  RUST_BACKTRACE = 1;
}
```
#### Step 3
```sh
cargo build --release
```
### Configure Server to run with loadmodule

#### Step 4
// services/redis.nix
```nix
{...}: {
  services.redis = {
    servers = {
      aliyss-assistant = {
        enable = true;
        port = 6379;
        settings = {
          loadmodule = ["/etc/systemd/redis/librejson.so"];
        };
      };
    };
  };
}
```
#### Step 5
I just copied the full contents of target/release from Step 3, but I don't think that's necessary.

// configuration.nix
```nix
{...}: {
  imports = [
    ./services/redis.nix
  ];

  environment.etc."systemd/redis/librejson.so" = {
    source = ./services/redis/release/librejson.so;
    mode = "755";
  };
}
```
