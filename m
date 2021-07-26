From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Mon, 26 Jul 2021 18:25:38 +0000
Message-ID: <131512.c886928120@nixpkgs.nixlore.dev>
In-Reply-To: <131512@nixpkgs.nixlore.dev>
References: <131512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512#issuecomment-886928120
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131512` at 289a7566 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- collectd
- collectd-data
- prometheus-varnish-exporter
- varnish (varnish63)
- varnish60
- varnish62

  2 suggestions:

- warning: unused-argument

Unused argument: `extraNativeBuildInputs`.
Near pkgs/servers/varnish/default.nix:5:31:
```
  |
5 |   common = { version, sha256, extraNativeBuildInputs ? [], extraPatches ? [] }:
  |                               ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/varnish/default.nix:20:7:
```
   |
20 |       buildInputs = [
   |       ^
```
--------

Result of `nixpkgs-review pr 131512` at 289a7566 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- collectd
- collectd-data
- prometheus-varnish-exporter
- varnish (varnish63)
- varnish60
- varnish62
