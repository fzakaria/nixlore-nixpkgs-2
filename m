From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Tue, 13 Oct 2020 05:18:39 +0000
Message-ID: <95542.c707494378@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-707494378
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I'm still trying to figure out `pkgs/tests`, but here's my derivation for the Redox kernel. So far I've never had the kernel compile but not work during runtime, so for now, successfully building this derivation should be a strong predictor of whether sysroot code is correct.

```nix
{ rustPlatform, fetchFromGitHub, fetchgit }:

rustPlatform.buildRustPackage rec {
  name = "redox-kernel-latest";

  src = fetchgit {
    url = "https://gitlab.redox-os.org/redox-os/kernel";
    rev = "0590a71b8759c773cd961680ed9f4c35474bd748";
    sha256 = "1cdf5bc0b0fjr8k7p8maax8dm2w9i9jz5j64a579yxb4hy7zzhda";
    fetchSubmodules = true;
  };

  cargoSha256 = "19dim0py5sqg2a0ifjz1q9vzzfzlmw90n4wqlsc9yxc553kla728";

  target = src + /targets/x86_64-unknown-none.json;
  buildType = "debug";
  RUSTFLAGS = "-C debuginfo=2 -C soft-float -C lto=thin -C embed-bitcode=yes";
  RUSTC_BOOTSTRAP = 1;

  outputs = [ "out" "dev" ];
  dontPatchShebangs = true;
  dontStrip = true;

  doCheck = false;
}
```

Build with:
```bash
$ nix-build -E 'with import /path/to/this/pr/nixpkgs {}; callPackage ./default.nix {}'
```
