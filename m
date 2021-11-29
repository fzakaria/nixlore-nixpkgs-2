From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Mon, 29 Nov 2021 04:39:38 +0000
Message-ID: <147801.c981286686@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-981286686
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is my current derivation I'm comparing to, building `13.2.2` on `nixos-21.11` (a newer version of https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-406710370):
```nix
{ stdenv, lib, fetchurl, fetchpatch, cmake, pkgconfig, makeWrapper
, python3
, python3Packages
, cunit
, lz4
, oathToolkit
, libuuid
, udev, libaio, utillinux, keyutils, fuse, libxfs
, leveldb, snappy, curl
, nss
, ncurses
, expat, boost, gperftools, gperf, yasm, rdma-core, kmod, cryptsetup, lvm2, coreutils, bzip2
}:

let
  version = "13.2.2";
  ceph-unwrapped = stdenv.mkDerivation {
    name = "ceph-unwrapped-${version}";

    src = fetchurl {
      url = "https://download.ceph.com/tarballs/ceph_${version}.orig.tar.gz";
      sha256 = "0h483n9iy0fkbqrhf7k0dzspwdpcaswkjwmc5n5c600fr6s1v9pk";
    };

    buildInputs = [
      udev
      libaio
      utillinux
      keyutils

      libuuid
      lz4
      leveldb
      snappy
      curl
      nss
      ncurses
      expat
      boost
      gperftools
      gperf
      fuse
      libxfs
      rdma-core
      oathToolkit
      bzip2
    ];

    nativeBuildInputs = [
      cmake
      cunit
      python3Packages.sphinx
      python3Packages.cython
      python3Packages.virtualenv
      python3Packages.pip
      yasm
      pkgconfig
      makeWrapper
    ];

    patches = [
      # TODO: remove when https://github.com/ceph/ceph/pull/21289 is merged
      ./ceph-volume-allow-loop.patch
      # TODO: remove when https://github.com/ceph/ceph/pull/20938 is merged
      ./dont-hardcode-bin-paths.patch
      (fetchpatch {
        name = "ceph-remove-subinterpreter-check.patch";
        url = "https://github.com/ceph/ceph/compare/v13.2.2...feb258244bacca0ffdcc7b6f562b2929d2e432b6.patch";
        sha256 = "0d9v3sqxr3zwlvqv1n3nllq3sdsq1xqrwlr9aai4f80zvllh3p6k";
      })
      # TODO: remove when over > 15.1.0
      ./fix-missing-include.patch
      (fetchpatch {
        name = "ceph-fix-python-const-char.patch";
        url = "https://github.com/ceph/ceph/commit/b29c65623f508082ded87af6f8d068ce8882f936.patch";
        sha256 = "sha256:0qggdqjivy9kbs7my38bjxifc2i8n34gh1hxi2nya18294si7cqk";
      })
      ./fix-include-assert.patch
      # Backport of fix for log spam every time `ceph` is invoked, with this warning:
      #     DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated since Python 3.3, and in 3.10 it will stop working
      (fetchpatch {
        name = "ceph-Fix-python-import-deprecation-warnings.patch";
        # Commit-pinned equivalent of: https://github.com/nh2/ceph/compare/ceph:v13.2.2...13.2.2-python-warnings.patch
        url = "https://github.com/nh2/ceph/compare/ceph:v13.2.2...9be54a0bc3c340d87e51540b4f6d38df9e2c1f13.patch";
        sha256 = "1pfby711nhla64crhrpa0ayq795hi4y1qghswb20l7w12z3nxsrr";
      })
    ];

    preConfigure = ''
      pushd systemd
      # Checking systemd units are unchanged:
      echo "Actual systemd file hashes:"
      sha256sum *.target *.service *.service.in | tee actual-systemd-hashes
      echo "Diff of actual systemd file hashes with expected ones:"
      diff -u ${./expected-systemd-hashes} actual-systemd-hashes
      if [ $? != 0 ]; then
        echo "Ceph's systemd files have changed. Please ensure that the corresponding units in ceph.nix of the ceph NixOS service are up to date, and bump ./expected-systemd-hashes."
        exit 1
      fi
      popd

      patchShebangs .
    '';

    # Flags from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ceph-git#n142
    cmakeFlags = [
      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
      "-DWITH_SYSTEM_BOOST=ON"
      "-DWITH_PYTHON3=ON"
      "-DWITH_SYSTEMD=OFF" # We need to make custom Nix units anyway
      "-DWITH_EMBEDDED=OFF"
      "-DWITH_OPENLDAP=OFF"
      "-DWITH_LTTNG=OFF"
      "-DWITH_BABELTRACE=OFF"
      "-DWITH_TESTS=OFF"

      # Can't build this for now because we get a build error from it:
      #     Traceback (most recent call last):
      #      File "/tmp/nix-build-ceph-unwrapped-13.2.0.drv-7/ceph-13.2.0/build/src/pybind/mgr/dashboard/node-env/bin/pip", line 7, in <module>
      #        from pip._internal import main
      #     ModuleNotFoundError: No module named 'pip._internal'
      "-DWITH_MGR_DASHBOARD_FRONTEND=OFF"
      # Can't build this for now because the vendored `spdk` build complains:
      #     /tmp/nix-build-ceph-unwrapped-13.2.0.drv-1/ceph-13.2.0/src/spdk/include/spdk_internal/lvolstore.h:41:10: fatal error: uuid/uuid.h: No such file or directory
      # We haven't figured out yet what's the problem here.
      "-DWITH_SPDK=OFF"
      "-DXFS_INCLUDE_DIR=${libxfs}/include"

      # This is needed otherwise Ceph will try to use sys_siglist which is now deprecated.
      "-DWITH_REENTRANT_STRSIGNAL=ON"
    ];

    # Set the LD_LIBRARY_PATH, otherwise Cython can't find the ceph libraries during compilation
    # We also need to include our install dir in PYTHONPATH otherwise pip will refuse to install ceph-disk.
    preBuild = ''
      export LD_LIBRARY_PATH=$PWD/lib:$LD_LIBRARY_PATH
      export PYTHONPATH=$(toPythonPath $out):$PYTHONPATH
    '';

    enableParallelBuilding = true;
  };

# do the binary wrapping in a separate derivation so that we don't need to rebuild ceph if only this changes
in
let
  # See https://github.com/ceph/ceph/blob/v13.2.2/src/pybind/mgr/dashboard/requirements.txt and perhaps others.
  # Update the URL to newer versions on upgrades.
  pythonEnv = python3.withPackages (pkgs: with pkgs; [
      python
      flask
      prettytable
      requests
      (cherrypy.overrideDerivation (old: { doInstallCheck = false; }))
      jinja2
      pecan
      pyopenssl
      setuptools
      werkzeug
      Mako
      bcrypt
    ]);
in
stdenv.mkDerivation {
  name = "ceph-${version}";

  buildInputs = [ ceph-unwrapped ];
  nativeBuildInputs = [ makeWrapper python3Packages.python ];

  buildCommand = let
    extraPythonPaths = with python3Packages;
      map
        (path: "$(toPythonPath ${path})")
        [ "$out"
          # Python dependencies from: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/ceph#n142
       ];
    in ''
      set -eo pipefail
      cp -rvs ${ceph-unwrapped} --no-preserve=mode $out

      # Some executables in `bin` call out to Python; wrap them all with PYTHONPATH so that this works.
      for script in $out/bin/*; do
        echo "Adding Python paths to $script"
        wrapProgram $script --suffix-each PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${pythonEnv})" \
          --suffix PATH : "$out/bin"
      done

      wrapProgram $out/bin/mount.ceph --suffix PATH : ${kmod}/bin
      wrapProgram $out/bin/ceph-volume --suffix PATH : "${lvm2}/bin:${utillinux}/bin:${coreutils}/bin:${cryptsetup}/bin"
  '';
}
```
/
