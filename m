From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Sat, 20 Aug 2022 13:50:12 +0000
Message-ID: <170534.c1221318530@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1221318530
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I tried to compile Meilisearch v0.28.1  (on x86_64-linux) and was surprised, it worked nearly out of the box and I fortunately did not come across the afore mentioned issues. I used the following package.

(Because I'm not very familiar with Darwin and there were some issues, I commented out the relevant things.)

```nix
{ stdenv
, lib
, rustPlatform
, fetchFromGitHub
#, Security
#, DiskArbitration
#, Foundation
}:

let version = "0.28.1";
in
rustPlatform.buildRustPackage {
  pname = "meilisearch";
  inherit version;
  src = fetchFromGitHub {
    owner = "meilisearch";
    repo = "MeiliSearch";
    rev = "v${version}";
    sha256 = "sha256-AjSzzOQ1K47tyc8Zn7kAU3B1UE9Tfvd3SvP7W13m6/o=";
  };
  cargoSha256 = "sha256-zRSAjOKKmL79eXrA6/ZNE3lo8MFdOqYJkcagcA51c6M=";
  buildNoDefaultFeatures = true;
  #buildInputs = lib.optionals stdenv.isDarwin [ Security DiskArbitration Foundation ];
  doCheck = false;

  meta = with lib; {
    broken = stdenv.isDarwin;
    description = "Powerful, fast, and an easy to use search engine ";
    homepage = "https://docs.meilisearch.com/";
    license = licenses.mit;
    maintainers = with maintainers; [ happysalada ];
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
  };
}
```
