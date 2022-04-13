From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.14.7 -> 3.14.8
Date: Wed, 13 Apr 2022 06:45:24 +0000
Message-ID: <164406.c1097619264@nixpkgs.nixlore.dev>
In-Reply-To: <164406@nixpkgs.nixlore.dev>
References: <164406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164406#issuecomment-1097619264
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, with either regular nixpkgs or unstable, qdigidoc4 crashes when opening an .asice container.
I hoped that this build would fix the crash (as per https://github.com/open-eid/libdigidocpp/pull/453 which got merged before the last libdigidocpp release in GitHub) - but it didn't.

```
$ nix-build -A libdigidocpp https://github.com/r-ryantm/nixpkgs/archive/368e6d00f8fa611682acae6c17ec2268d9239795.tar.gz
[build logs]
/nix/store/4b37hz0xdp4lzy4dnc2apbnnkgsddans-libdigidocpp-3.14.8

$ result/bin/digidoc-tool open file.asice
Version
  digidoc-tool version: 3.14.8.0
  libdigidocpp version: 3.14.8.0
2022-04-13T06:38:31Z I [X509CertStore.cpp:85] - Loaded 50 certificates into TSL certificate store.
Container file: file.asice
Container type: application/vnd.etsi.asic-e+zip
Documents (1):

  Document (application/pdf): file.pdf (32113 bytes)

Signatures (1):
  Signature 0 (BES/time-stamp):
malloc(): unaligned tcache chunk detected
Aborted (core dumped)
```
