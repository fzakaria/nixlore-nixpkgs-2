From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Tue, 09 May 2023 16:37:32 +0000
Message-ID: <230900.rc1188865179@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1188843818@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1188843818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1188865179
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, stdenv
> +, fetchzip
> +, autoPatchelfHook
> +, zlib
> +, gcc-unwrapped
> +}:
> +
> +stdenv.mkDerivation rec {

Here's the initial source version for the reference.
I got stuck at the `outputHashes`, as the `wit-bindgen-gen-core` is specified twice and I cannot figure out how to add a second hash for the same entry (possibly a shortcoming of a set-based hash setting for dependencies).

Initial source version
```nix
{ lib
, stdenv
, rustPlatform
, fetchFromGitHub 
}:

rustPlatform.buildRustPackage rec {
  pname = "fermyon_spin";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "fermyon";
    repo = "spin";
    rev = "v${version}";
    sha256 = "sha256-WauKRih/X4r43t4bAsfCcEWkYDwvOh0lRwGimayjCVw=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "bindle-0.8.0" = lib.fakeHash;
      "cargo-target-dep-0.1.0" = lib.fakeHash;
      "cloud-openapi-0.1.0" = lib.fakeHash;
      "dkregistry-0.5.1-alpha.0" = lib.fakeHash;
      "hippo-0.16.1" = lib.fakeHash;
      "host-0.0.0" = lib.fakeHash;
      "oci-distribution-0.9.3" = lib.fakeHash;
      "wasm-encoder-0.25.0" = lib.fakeHash;
      "wit-bindgen-gen-core-0.2.0" = lib.fakeHash;
    };
  };

  meta = with lib; {
    description = "Framework for building, deploying, and running fast, secure, and composable cloud microservices with WebAssembly.";
    homepage = "https://github.com/fermyon/spin";
    license = with licenses; [ asl20 ];
    maintainers = with maintainers; [ mglolenstine ];
    platforms = platforms.linux;
  };
}
  ```
