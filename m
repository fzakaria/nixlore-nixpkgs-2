From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 23:17:36 +0000
Message-ID: <171274.c1115458550@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115458550
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current draft to build from source
```nix
/*
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
*/

{ lib
, stdenv
, fetchFromGitLab
, fetchurl
, autoreconfHook
, perl
, mm-common
, pkg-config
, file
, glibmm
, gst_all_1
, nix-update-script
}:

let
  perlWithPkgs = (perl.withPackages (p: [ p.XMLParser ]));
in

stdenv.mkDerivation rec {
  pname = "gstreamermm";
  version = "unstable-2021-09-15";

  outputs = [ "out" "dev" ];

  src = fetchFromGitLab {
    # https://gitlab.gnome.org/GNOME/gstreamermm
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gstreamermm";
    rev = "dfd80ddb4eac02ae6c48a076a9cd9a1dc9e7bed2";
    sha256 = "sha256-4VwVyu0RzvtsTq/UWZ3//KCY0qxfMrdqDCpMnEGe9YA=";
  };

  nativeBuildInputs = [
    autoreconfHook
    mm-common
    pkg-config
    file
  ];

  propagatedBuildInputs = [
    glibmm
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
  ];

  # enableParallelBuilding = true;

  GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
  PERL = "${perlWithPkgs}/bin/perl";

  # must run before autoreconfPhase
  postPatch = ''
    autoupdate
    sed -i '/^autoreconf /d' autogen.sh
    NOCONFIGURE=1 ./autogen.sh
  '';

  configureFlags = [ "--enable-maintainer-mode" ]; # generate cpp files from hg files

  makeFlags = "V=1";

  passthru = {
    updateScript = nix-update-script {
      attrPath = "gst_all_1.gstreamermm";
    };
  };

  meta = with lib; {
    description = "C++ interface for GStreamer";
    homepage = "https://gstreamer.freedesktop.org/bindings/cplusplus.html";
    license = licenses.lgpl21Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ romildo ];
  };
}
```
still getting
```
make[2]: Entering directory '/build/source/gstreamer/gstreamermm'
make[2]: *** No rule to make target 'allocator.cc', needed by 'allocator.lo'.  Stop.
```
