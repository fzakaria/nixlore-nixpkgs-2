From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package-request: rust-script: Run Rust files and expressions without any setup or compilation.
Date: Tue, 01 Jun 2021 17:45:07 +0000
Message-ID: <121227.c852323711@nixpkgs.nixlore.dev>
In-Reply-To: <121227@nixpkgs.nixlore.dev>
References: <121227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121227#issuecomment-852323711
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have so far, if anyone else wants to pick it up have fun. It currently fails on the tests and I don't have time to work it out.
```nix
{ lib
, fetchFromGitHub
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "rust-script";
  version = "0.14.0";

  src = fetchFromGitHub {
    owner = "fornwall";
    repo = "rust-script";
    rev = "v${version}";
    sha256 = "dMyrwS6CmKwS+zQdSDcf+Q/j9nMUZmlItiEoXimoyg8=";
  };

  cargoSha256 = "eZsowDPFaIG/GmZFSBiSjl+qTrduAuuHpGPRK3WgauU=";

  meta = with lib; {
    description = "Run Rust files and expressions as scripts without any setup or compilation step.";
    homepage = "https://github.com/fornwall/rust-script";
    license = with licenses; [ mit asl20 ];
    maintainers = with maintainers; [ ethancedwards8 ];
  };
}
```
