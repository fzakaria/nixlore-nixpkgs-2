From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Fri, 13 Oct 2023 12:49:42 +0000
Message-ID: <259275.c1761467099@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1761467099
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to resolve this by creating fixed-output derivations for the external plugins, and "injecting" them into the `buildGoModule`-based derivation?

```nix
mercure = buildGoModule rec {
  pname = "mercure";
  version = "0.15.5";
  src = fetchFromGitHub {
    owner = "dunglas";
    repo = "mercure";
    rev = "v${version}";
    hash = "sha256-DyKNKhxjnOfxYcp3w1nB6kxs9c4ZaHL0AN0Eb5vc6mA=";
  };
  subPackages = [ "." ];
  phases = [ "unpackPhase" "patchPhase" "configurePhase" "buildPhase" ];
  buildPhase = "cp -R . $out";
  vendorHash = "sha256-ZubgU8X7zPgzdFo1/aM8pNCCY29+WjVH+pVSll1lUlE=";
}
```

@augustebaum @imincik @kubaneko and me tried to get this to work, but unfortunately we do not understand enough about `buildGoModule` works. We think that it would be reasonable to add output from derivations as additional inputs for building a Go module. Just adding the dependencies to `vendor/` would again result in changes to `vendorHash`, but maybe there's a trick involving `proxyVendor = true`? Maybe it even requires changes to `buildGoModule`?

If that's not possible, then your solution is a good compromise between exposing hashes to the user and complexity of a clean implementation.
