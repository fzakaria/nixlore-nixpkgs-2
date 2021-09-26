From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libressl: 3.2.5 -> 3.4.0, enable tests, add patch for CVE-2021-41581
Date: Sun, 26 Sep 2021 16:31:38 +0000
Message-ID: <139545.c927333236@nixpkgs.nixlore.dev>
In-Reply-To: <139545@nixpkgs.nixlore.dev>
References: <139545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139545#issuecomment-927333236
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139545` at 3c0cacbd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61

  1 package skipped due to time constraints:

- libressl (libressl_3_4)

  15 packages built successfully:

- acme-client
- catgirl
- disnix
- disnixos
- dydisnix
- dysnomia
- mydumper
- netcat
- notemap
- nyxt
- openntpd (openntpd_nixos)
- opensmtpd
- pounce
- telescope
- twa

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/etc/ssl/cert.pem"' doesn't match anything in file './tls/tls_config.c'
Near pkgs/development/libraries/libressl/default.nix:57:0:
```
   |
57 |       description = "Free TLS/SSL implementation";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libressl/default.nix:59:7:
```
   |
59 |       license = with licenses; [ publicDomain bsdOriginal bsd0 bsd3 gpl3 isc openssl ];
   |       ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libressl/default.nix:1:41:
```
  |
1 | { stdenv, fetchurl, lib, cmake, cacert, fetchpatch
  |                                         ^
```
