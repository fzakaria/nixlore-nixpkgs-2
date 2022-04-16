From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network_cmds fails to build on unstable and master
Date: Sat, 16 Apr 2022 22:12:19 +0000
Message-ID: <168977.c1100762668@nixpkgs.nixlore.dev>
In-Reply-To: <168977@nixpkgs.nixlore.dev>
References: <168977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168977#issuecomment-1100762668
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the commit that broke the build on my system:
```
49c51cdd516d51e3ebbb7930e5edb4174c25a0fa is the first bad commit
commit 49c51cdd516d51e3ebbb7930e5edb4174c25a0fa
Author: ajs124 <git@ajs124.de>
Date:   Wed Dec 15 17:48:19 2021 +0000

    openssl_1_0_2: drop

 .../libraries/openssl/1.0.2/darwin64-arm64.patch         | 12 ------------
 .../libraries/openssl/1.0.2/nix-ssl-cert-file.patch      | 16 ----------------
 .../openssl/1.0.2/use-etc-ssl-certs-darwin.patch         | 13 -------------
 .../libraries/openssl/1.0.2/use-etc-ssl-certs.patch      | 13 -------------
 pkgs/development/libraries/openssl/default.nix           | 14 --------------
 .../apple-source-releases/network_cmds/default.nix       |  4 ++--
 pkgs/top-level/all-packages.nix                          |  1 -
 7 files changed, 2 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/1.0.2/darwin64-arm64.patch
 delete mode 100644 pkgs/development/libraries/openssl/1.0.2/nix-ssl-cert-file.patch
 delete mode 100644 pkgs/development/libraries/openssl/1.0.2/use-etc-ssl-certs-darwin.patch
 delete mode 100644 pkgs/development/libraries/openssl/1.0.2/use-etc-ssl-certs.patch
```
