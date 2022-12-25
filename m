From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wetty
Date: Sun, 25 Dec 2022 11:08:59 +0000
Message-ID: <185773.c1364664057@nixpkgs.nixlore.dev>
In-Reply-To: <185773@nixpkgs.nixlore.dev>
References: <185773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185773#issuecomment-1364664057
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this done, [shellinabox](https://github.com/shellinabox/shellinabox) can be resurrected like so.
I strongly recommend putting this behind another layer of authentication, though, as it was last updated in 2019.

`shellinabox.nix`
```nix
{ lib, callPackage, fetchFromGitHub, fetchurl, openssl_1_1 }:

((callPackage (import (fetchFromGitHub {
  owner = "NixOS";
  repo = "nixpkgs";
  rev = "363ef08971726937cd6a63de0efef7f8ba657b18";
  sha256 = "sha256-QRKAn5yLMyohZKsK72Vkd6HQUh3t5tDpFyI/Y7T3ASg=";
}) { }).shellinabox.override) { openssl = openssl_1_1; }).overrideAttrs
({ patches, ... }: {
  patches = patches ++ [
    # OpenSSL 1.1
    (fetchurl {
      url =
        "https://github.com/shellinabox/shellinabox/commit/c32f3d365a0848eb6b3350ec521fcd4d1d098295.patch";
      hash = "sha256-Q8otJUip1YQJb0ZSF89BjSvrCh4PQe4R7Rb7mtm33tk=";
    })
  ];
})
```

`configuration.nix`
```
{
  nixpkgs.overlays = [
    (self: super: {
      shellinabox = super.callPackage ./shellinabox { };
    })
  ];
}
```
