From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-raze: fix darwin
Date: Sat, 29 May 2021 00:33:17 +0000
Message-ID: <124343.rc641864302@nixpkgs.nixlore.dev>
In-Reply-To: <124343.patch.b69f74e137ae@nixpkgs.nixlore.dev>
References: <124343@nixpkgs.nixlore.dev> <124343.patch.b69f74e137ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124343#discussion_r641864302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-raze/default.nix b/pkgs/development/tools/rust/cargo-raze/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [ curl libgit2 openssl ]
>      ++ lib.optional stdenv.isDarwin Security;
>  
> -  doCheck = true;
> +  doCheck = ! stdenv.isDarwin;

```suggestion
  # thread 'main' panicked at 'Cannot ping mock server.: "cannot send request to mock server: cannot send request to mock server: failed to resolve host name"'
  # __darwinAllowLocalNetworking does not fix the panic
  doCheck = !stdenv.isDarwin;
```
