From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgphoto2 probably needs updating udev generation
Date: Thu, 11 Nov 2021 20:52:39 +0000
Message-ID: <145544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145544
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently use version `175` and export it to `40-gphoto2.rules`

https://github.com/NixOS/nixpkgs/blob/26f5e6dd5f2d703d5c39d661540397ea119aa94f/pkgs/development/libraries/libgphoto2/default.nix#L40

The help page suggests there is version 201 and the file name should be `90-libgphoto2.rules`:

https://github.com/gphoto/libgphoto2/blob/4a0d9dcb1fffd226925da095684dfce2184fe430/packaging/generic/print-camera-list.c#L1417 ([modes should called versions](https://github.com/gphoto/libgphoto2/pull/743))

The change will also likely need a hwdb file according to:

https://github.com/gphoto/libgphoto2/blob/4a0d9dcb1fffd226925da095684dfce2184fe430/packaging/generic/print-camera-list.c#L508

This is apparently required to support cameras that use SCSI tunneling support:

https://github.com/gphoto/libgphoto2/blob/4a0d9dcb1fffd226925da095684dfce2184fe430/packaging/generic/print-camera-list.c#L744-L746

cc @jcumming (maintainer) @league ([introduced](https://github.com/NixOS/nixpkgs/commit/6eead52e1252413ea835fa1261bbf73ff569d23d) the udev file)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145544
