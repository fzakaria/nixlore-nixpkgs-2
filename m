From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Wed, 20 Oct 2021 10:08:44 +0000
Message-ID: <141684.c947522107@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-947522107
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a weird error building rust executables on darwin-x86_64
```
/nix/store/9bfrvss4b2jmpffh00m2drwd0z3j5zfm-cargo-1.55.0/bin/cargo: line 5: /nix/store/9bfrvss4b2jmpffh00m2drwd0z3j5zfm-cargo-1.55.0/bin/.cargo-wrapped: cannot execute binary file: Exec format error
/nix/store/9bfrvss4b2jmpffh00m2drwd0z3j5zfm-cargo-1.55.0/bin/cargo: line 5: /nix/store/9bfrvss4b2jmpffh00m2drwd0z3j5zfm-cargo-1.55.0/bin/.cargo-wrapped: Undefined error: 0
```
this can be replicated by building alacritty for example.

I wonder if this could be coming from rust/cargo.nix
```
    # NOTE: We override the `http.cainfo` option usually specified in
    # `.cargo/config`. This is an issue when users want to specify
    # their own certificate chain as environment variables take
    # precedence
    wrapProgram "$out/bin/cargo" \
      --suffix PATH : "${rustc}/bin" \
      --set CARGO_HTTP_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt" \
      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
```
