From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: influxdb2 due to libflux
Date: Thu, 07 Sep 2023 15:45:16 +0000
Message-ID: <253877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253877
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *influxdb2*

### Build log
(as shown by `nom-build`)

```
libflux>    Compiling flux v0.154.0 (/build/source/libflux/flux)
libflux> error: private item shadows public glob re-export
libflux>   --> flux/src/lib.rs:12:16
libflux>    |
libflux> 12 | use fluxcore::{Database, Flux};
libflux>    |                ^^^^^^^^
libflux>    |
libflux> note: the name `Database` in the type namespace is supposed to be publicly re-exported here
libflux>   --> flux/src/lib.rs:16:46
libflux>    |
libflux> 16 | pub use fluxcore::{ast, formatter, semantic, *};
libflux>    |                                              ^
libflux> note: but the private item here shadows it
libflux>   --> flux/src/lib.rs:12:16
libflux>    |
libflux> 12 | use fluxcore::{Database, Flux};
libflux>    |                ^^^^^^^^
libflux> note: the lint level is defined here
libflux>   --> flux/src/lib.rs:1:38
libflux>    |
libflux> 1  | #![cfg_attr(feature = "strict", deny(warnings, missing_docs))]
libflux>    |                                      ^^^^^^^^
libflux>    = note: `#[deny(hidden_glob_reexports)]` implied by `#[deny(warnings)]`
libflux>
libflux> error: private item shadows public glob re-export
libflux>   --> flux/src/lib.rs:12:26
libflux>    |
libflux> 12 | use fluxcore::{Database, Flux};
libflux>    |                          ^^^^
libflux>    |
libflux> note: the name `Flux` in the type namespace is supposed to be publicly re-exported here
libflux>   --> flux/src/lib.rs:16:46
libflux>    |
libflux> 16 | pub use fluxcore::{ast, formatter, semantic, *};
libflux>    |                                              ^
libflux> note: but the private item here shadows it
libflux>   --> flux/src/lib.rs:12:26
libflux>    |
libflux> 12 | use fluxcore::{Database, Flux};
libflux>    |                          ^^^^
libflux>
libflux> error: could not compile `flux` (lib) due to 2 previous errors
```

### Additional context

current nixpkgs' libflux version is from 2022-11-13, latest is 2023-05-26
i tried updating to that, but it fails in the same way

### Notify maintainers

@danderson
@abbradar 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11.git.da026e8d0169`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"musnix, nixos, nixos-hardware"`
 - channels(evils): `"home-manager, nixos-unstable, nixpkgs"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253877
