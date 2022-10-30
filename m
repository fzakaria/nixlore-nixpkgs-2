From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sun, 30 Oct 2022 18:33:25 +0000
Message-ID: <186276.c1296322498@nixpkgs.nixlore.dev>
In-Reply-To: <186276@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#issuecomment-1296322498
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation still fails:
```
at 19:30:46 ❯ nix-build . --arg crossSystem '{config="armv7l-unknown-linux-gnueabihf"; }' -A postgresqlPackages.timescaledb_toolkit
this derivation will be built:
  /nix/store/4g9k3gd471m8159z2r598h61zpmlampn-timescaledb_toolkit-armv7l-unknown-linux-gnueabihf-1.11.0.drv
building '/nix/store/4g9k3gd471m8159z2r598h61zpmlampn-timescaledb_toolkit-armv7l-unknown-linux-gnueabihf-1.11.0.drv'...
unpacking sources
unpacking source archive /nix/store/n2dy6l5in80y08124w638fwqzznbrrwg-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/yfqjw70f43d50q6s5cshahwksc3zl75n-timescaledb_toolkit-1.11.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.11.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Executing cargo-pgx buildPhase
/nix/store/l43k9kqpwdr2a85d278www19k4s6609g-stdenv-linux/setup: line 1403: /nix/store/cdkf0n2g9zf7vknbjp4j4di503dkq3y4-cargo-pgx-armv7l-unknown-linux-gnueabihf-0.4.5/bin/cargo-pgx: cannot execute binary file: Exec format error
error: builder for '/nix/store/4g9k3gd471m8159z2r598h61zpmlampn-timescaledb_toolkit-armv7l-unknown-linux-gnueabihf-1.11.0.drv' failed with exit code 126;
       last 10 log lines:
       > Finished cargoSetupPostUnpackHook
       > patching sources
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.11.0-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > Executing cargo-pgx buildPhase
       > /nix/store/l43k9kqpwdr2a85d278www19k4s6609g-stdenv-linux/setup: line 1403: /nix/store/cdkf0n2g9zf7vknbjp4j4di503dkq3y4-cargo-pgx-armv7l-unknown-linux-gnueabihf-0.4.5/bin/cargo-pgx: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/4g9k3gd471m8159z2r598h61zpmlampn-timescaledb_toolkit-armv7l-unknown-linux-gnueabihf-1.11.0.drv'.
```
it somehow uses `cargo-pgx` compiled for the host platform, despite it being listed in `nativeBuildInputs` and should be used in the version compiled for the build platform, or not? I have to admit, I don't understand that very well.
