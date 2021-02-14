From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Sun, 14 Feb 2021 23:19:51 +0000
Message-ID: <112764.c778859160@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778859160
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but then the discussion in #85703 seemed to indicate that having the "name" in the package was in general preferable to having them all called `cargo-deps-vendor.tar.gz`

This interpretation is wrong. Consider a following example:
```nix
with import <nixpkgs> {};
  
[
  (fetchurl {
    name = "foo-1.2.3.tar.gz";
    url = "https://example.com";
    sha256 = "sha256-6o+sfGX7WJsNU1YPUlH3T56bJDR43Laz6nm142RJyNk=";
  })
  (fetchurl {
    name = "cargo-deps-vendor.tar.gz";
    url = "https://example.com";
    sha256 = "sha256-6o+sfGX7WJsNU1YPUlH3T56bJDR43Laz6nm142RJyNk=";
  })
]
```
Filename in the store has no effect on the hash, and this is why nobody suggests to wipe the names in the store paths.
