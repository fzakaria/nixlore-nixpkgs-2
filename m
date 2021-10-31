From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to fetch Rust/Cargo dependencies through TLS-intercepting proxy
Date: Sun, 31 Oct 2021 20:30:41 +0000
Message-ID: <89526.c955786701@nixpkgs.nixlore.dev>
In-Reply-To: <89526@nixpkgs.nixlore.dev>
References: <89526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89526#issuecomment-955786701
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 right, i somehow found a solution for the proxying issue, however the intercepting proxy is also messing with the source files when building from source. For reference, this is the solution i came up with:

```nix
let
  fetchCargoTarball = rustPlatform.fetchCargoTarball.override { cargo = cargo.override { cacert = my-cacert;}; };
in
(rustPlatform.buildRustPackage.override { inherit fetchCargoTarball;  }) rec {
...
```
this will result in a rebuild of the rustPlatform with the injected cacert file. However it would be great if this would not be necessary in first place and cargo would honor the ca-bundle set via `SSL_CERT_FILE`
