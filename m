From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.7
Date: Sun, 21 Mar 2021 05:19:22 +0000
Message-ID: <112672.c803515163@nixpkgs.nixlore.dev>
In-Reply-To: <112672@nixpkgs.nixlore.dev>
References: <112672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112672#issuecomment-803515163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112672` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- collectd
- collectd-data
- domoticz
- mosquitto

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

collectd:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/collectd/default.nix:47:5:
```
   |
47 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/collectd/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/system/collectd/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, darwin, callPackage
  |                          ^
```
