From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Sat, 10 Apr 2021 20:56:24 +0000
Message-ID: <119054.c817201090@nixpkgs.nixlore.dev>
In-Reply-To: <119054@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#issuecomment-817201090
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/1rk0xday73ikg2zjfgzwgl7igdwv21ha-passerine-0.9.2.drv' failed with exit code 101; last 10 log lines:
  patching sources
  Executing cargoSetupPostPatchHook
  Validating consistency between /build/source//Cargo.lock and /build/passerine-0.9.2-vendor.tar.gz/Cargo.lock
  Finished cargoSetupPostPatchHook
  configuring
  building
  Executing cargoBuildHook
  ++ env CC_x86_64-unknown-linux-gnu=/nix/store/xicw4xz0fnd9kmbdlnj6kajd4wz5im7l-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/xicw4xz0fnd9kmbdlnj6kajd4wz5im7l-gcc-wrapper-10.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/xicw4xz0fnd9kmbdlnj6kajd4wz5im7l-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/xicw4xz0fnd9kmbdlnj6kajd4wz5im7l-gcc-wrapper-10.2.0/bin/c++ cargo build -j 64 --target x86_64-unknown-linux-gnu --frozen --release
  error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
  If you want to try to generate the lock file without accessing the network, use the --offline flag.
```

The Cargo.lock file says that the version is 0.9.1, but the Cargo.toml says it's 0.9.2 - you should ask upstream to fix it, but you can also patch it with `cargoPatches` in the meantime.
