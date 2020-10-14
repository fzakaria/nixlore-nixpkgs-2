From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 14 Oct 2020 04:24:23 +0000
Message-ID: <95542.c708147868@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-708147868
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK! I added something along the lines of what I was thinking for managing the targets in Nix. With docs, too :).

BTW your redox example is missing `nasm`. Collapsed below is the fixed version
```nix
{ rustPlatform, fetchFromGitHub, fetchgit, nasm }:

rustPlatform.buildRustPackage rec {
  name = "redox-kernel-latest";

  src = fetchgit {
    url = "https://gitlab.redox-os.org/redox-os/kernel";
    rev = "0590a71b8759c773cd961680ed9f4c35474bd748";
    sha256 = "1cdf5bc0b0fjr8k7p8maax8dm2w9i9jz5j64a579yxb4hy7zzhda";
    fetchSubmodules = true;
  };

  outputs = [ "out" "dev" ];

  nativeBuildInputs = [ nasm ];

  cargoSha256 = "19dim0py5sqg2a0ifjz1q9vzzfzlmw90n4wqlsc9yxc553kla728";

  target = src + /targets/x86_64-unknown-none.json;
  buildType = "debug";
  RUSTFLAGS = "-C debuginfo=2 -C soft-float -C lto=thin -C embed-bitcode=yes";
  RUSTC_BOOTSTRAP = 1;

  dontPatchShebangs = true;
  dontStrip = true;

  doCheck = false;
}
```
What I wrote still needs tests as does everything else, but we can work on that next.
