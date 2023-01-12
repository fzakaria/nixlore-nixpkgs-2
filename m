From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to fetch Rust/Cargo dependencies through TLS-intercepting proxy
Date: Thu, 12 Jan 2023 13:01:48 +0000
Message-ID: <89526.c1380307206@nixpkgs.nixlore.dev>
In-Reply-To: <89526@nixpkgs.nixlore.dev>
References: <89526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89526#issuecomment-1380307206
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A easier workaround which doesn't rebuild the cargo:

```nix
  buildRustPackage = rustPlatform.buildRustPackage.override {
    fetchCargoTarball = rustPlatform.fetchCargoTarball.override {
      cargo = writeShellScriptBin "cargo" ''
        export CARGO_HTTP_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
        export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
        ${cargo}/bin/.cargo-wrapped "$@"
      '';
    };
  };
```
