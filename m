From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] Improve c-ares packaging
Date: Thu, 13 Oct 2022 17:48:58 +0000
Message-ID: <191135.c1277969140@nixpkgs.nixlore.dev>
In-Reply-To: <191135@nixpkgs.nixlore.dev>
References: <191135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191135#issuecomment-1277969140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the c-ares for curl builds, but just c-ares fails to build due to broken pkgconfig references.

```
c-ares> Broken paths found in a .pc file! /nix/store/nfd70ibhz187zalnw9rn120rdzfzn1sk-c-ares-1.18.1-dev/lib/pkgconfig/libcares.pc
c-ares> The following lines have issues (specifically '//' in paths).
c-ares> 8:exec_prefix=${prefix}//nix/store/x5yg99hcyrw8s3f9jjif80xr0pz7w3hk-c-ares-1.18.1/bin
c-ares> 9:libdir=${prefix}//nix/store/x5yg99hcyrw8s3f9jjif80xr0pz7w3hk-c-ares-1.18.1/lib
c-ares> It is very likely that paths are being joined improperly.
c-ares> ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"
c-ares> Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details.
