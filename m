From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] koreader: init at 2022.05.1 (built from source)
Date: Wed, 22 Jun 2022 11:13:25 +0000
Message-ID: <178557.patch.1078d4693534@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557/commits/1078d46935348dfcc4995b0a8d7c3beb88edf142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression (`koreader/default.nix`) builds koreader from source.

The previous koreader expression has been renamed `koreader-bin` as
suggested by @AndersonTorres, and has been moved to koreader/bin.nix.

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/misc/koreader/default.nix  | 255 +++++++++++++++++++
 pkgs/applications/misc/koreader/vendored.nix | 233 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |   1 +
 3 files changed, 489 insertions(+)
 create mode 100644 pkgs/applications/misc/koreader/default.nix
 create mode 100644 pkgs/applications/misc/koreader/vendored.nix

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
new file mode 100644
index 000000000000..94e5119d4604
--- /dev/null
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -0,0 +1,255 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchgit
+, fetchFromGitHub
+, git
+, pkgconfig
+, cmake
+, coreutils
+, autoconf
+, automake
+, libtool
+, lua51Packages
+, perl
+, which
+, python27
+, python3
+, glib
+, gnutar
+, gtk3-x11
+, sdcv
+, SDL2
+, patchelf
+, makeWrapper
+}:
+
+let
+  pname = "koreader";
+  version = "2022.05.1";
+
+  luaPackages = lua51Packages; # must match version vendored within koreader
+  luarocks = luaPackages.luarocks;
+
+  # Maybe this should go in lib/attrs.nix?
+  mapAttrsToConcatStringSep = sep: func: val:
+    lib.concatStringsSep sep (lib.mapAttrsToList func val);
+
+  # Maybe this should go in `buildLuaRocksPackage` as a `passthru`?
+  # This assembles a `.rock` from lua package, allowing it to be
+  # reinstalled in the local "tree" used during koreader's build
+  # process.
+  buildLuaRockPackage = luaPackage:
+     luaPackage.overrideAttrs (oa: {
+        postInstall = ''
+          $LUAROCKS pack --tree=$out ${oa.pname}
+          rm -rf $out
+          mkdir -p $out
+          mv *.rock $out/
+          '' + oa.postInstall or "";
+      });
+
+  vendoredLuaRockPackages = lib.lists.map buildLuaRockPackage [
+    luaPackages.lpeg
+    luaPackages.luajson
+  ];
+
+  # Read the hand-maintained data in the vendored.nix file, then add
+  # additional attrs (isGit, dest, fetched) computed therefrom.
+  vendored = lib.mapAttrs (name: attrs:
+    with attrs;
+    let
+      isGit = attrs?tag || attrs?rev;
+      dest = if isGit
+             then "base/thirdparty/${name}/build/git_checkout/${name}"
+             else "base/thirdparty/${name}/build/downloads/${filename}";
+      fetched =
+        if isGit
+        then fetchgit {
+          inherit (attrs) url hash;
+          rev = attrs.rev or "refs/tags/${attrs.tag}";
+        }
+        else fetchurl {
+          inherit (attrs) url hash;
+        };
+    in attrs // { inherit isGit dest fetched; })
+    (import ./vendored.nix);
+
+  # Any valid git tag name can be used here (see `postPatch`).
+  placeholder-git-tag = "nixpkgs-placeholder-git-tag";
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "koreader";
+    repo = "koreader";
+    rev = "v${version}";
+    hash = "sha256-ndVbuL2kspyv5FSBwdAEJEKR9xBh/VbTuC6tHOQqXc0=";
+    fetchSubmodules = true;
+  };
+
+  postUnpack =
+    mapAttrsToConcatStringSep "\n"
+      (name: attrs:
+        with attrs;
+        # Fetch vendored deps and put them where koreader expects.
+        ''
+        mkdir -p $(dirname $sourceRoot/${dest})
+        cp -ar ${fetched} $sourceRoot/${dest}
+        chmod -R u+w $sourceRoot/${dest}
+        ''
+        # see `postPatch` for why this substitution is performed
+        + lib.optionalString (attrs?rev) ''
+        substituteInPlace \
+          $sourceRoot/base/thirdparty/${name}/CMakeLists.txt \
+          --replace ${rev} ${placeholder-git-tag}
+        ''
+      )
+      vendored;
+
+  # the usual /usr/bin/env headaches...
+  prePatch = ''
+    for A in \
+      openssl/build/git_checkout/openssl/config \
+      glib/build/git_checkout/glib/glib/gtester-report.in \
+      glib/build/git_checkout/glib/gobject/glib-mkenums.in \
+      glib/build/git_checkout/glib/gobject/tests/taptestrunner.py \
+      glib/build/git_checkout/glib/gobject/glib-genmarshal.in \
+      glib/build/git_checkout/glib/gio/gio-querymodules-wrapper.py \
+      glib/build/git_checkout/glib/gio/tests/gengiotypefuncs.py \
+      glib/build/git_checkout/glib/gio/gdbus-2.0/codegen/gdbus-codegen.in \
+      ; do substituteInPlace base/thirdparty/$A \
+           --replace \
+             /usr/bin/env \
+             ${coreutils}/bin/env \
+      ; done
+
+    # when setting --libdir explicitly, newer libtools like nixpkgs'
+    # expect a trailing slash; otherwise you get "cannot install...to
+    # a directory not ending in"
+    substituteInPlace \
+      base/thirdparty/harfbuzz/CMakeLists.txt \
+      --replace \
+        BINARY_DIR}/lib   \
+        BINARY_DIR}/lib/
+
+    # All projects are downloaded using ko_write_gitclone_script --
+    # except sdcv, which uses download_project, so it needs special
+    # handling.
+    substituteInPlace \
+      base/thirdparty/sdcv/CMakeLists.txt \
+      --replace \
+        ${vendored.sdcv.url} \
+        '${"$"}{CMAKE_BINARY_DIR}/../git_checkout/sdcv'
+    ''
+  ;
+
+  # For projects fetched by tag reference, koreader expects to find
+  # the fetched tag in the local clone; if it doesn't, it will try
+  # to fetch from the origin which accesses the network.  These tags
+  # will be missing because fetchgit must delete all git tags when
+  # cloning in order to give deterministic results.
+  #
+  # Therefore we create a commit (which includes any modifications
+  # made to the subproject in the `prePatch` phase) and a tag at
+  # that commit.  For cloned-by-tag repositories we create a tag
+  # with the expected name; for cloned-by-hash repositories we
+  # create a tag named ${placeholder-git-tag}, which is
+  # substitute(d)InPlace for the hash in the CMakeLists.txt during the
+  # `postUnpack` phase.
+  postPatch =
+    mapAttrsToConcatStringSep "\n"
+      (name: attrs: lib.optionalString (attrs.isGit) ''
+        git -C ${attrs.dest} init
+        git -C ${attrs.dest} config --local user.email "you@example.com"
+        git -C ${attrs.dest} config --local user.name  "Your Name"
+        git -C ${attrs.dest} add -A
+        git -C ${attrs.dest} commit --quiet -m postPatch || true
+        git -C ${attrs.dest} tag -f ${attrs.tag or placeholder-git-tag}
+        '')
+      vendored;
+
+  nativeBuildInputs = [
+    git
+    cmake
+    autoconf
+    automake
+    libtool
+    pkgconfig
+    which
+    perl
+    coreutils
+    luarocks
+    python27
+    python3
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk3-x11
+    SDL2
+    glib
+    luaPackages.luajson
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  # nativeBuildInputs=[cmake] enables this; we must re-disable it
+  enableParallelBuilding = false;
+
+  preBuild =
+    lib.strings.concatMapStringsSep "\n"
+      (pkg: ''
+        ${luarocks}/bin/luarocks install \
+          --tree=base/build/$(${stdenv.cc}/bin/cc -dumpmachine)/rocks \
+          ${pkg}/*.rock
+        '')
+      vendoredLuaRockPackages;
+
+  makeFlags = [
+    "PARALLEL_JOBS=$NIX_BUILD_CORES"
+    "IS_RELEASE=1"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+
+    mkdir -p $out/share/{applications,pixmaps,man/man1}
+    cp platform/debian/koreader.desktop $out/share/applications/
+    cp platform/debian/koreader.1       $out/share/man/man1/
+    cp resources/koreader.png           $out/share/pixmaps/
+
+    mkdir -p $out/bin
+    cp platform/debian/koreader.sh $out/bin/koreader
+    patchShebangs $out/bin/koreader
+
+    mkdir -p $out/lib
+    cp -rL koreader-emulator-$(${stdenv.cc}/bin/cc -dumpmachine)/koreader \
+      $out/lib/koreader
+    ${patchelf}/bin/patchelf --add-rpath $out/lib/koreader/libs/ \
+      $out/lib/koreader/libs/*.so*
+    ${patchelf}/bin/patchelf --allowed-rpath-prefixes /nix/store \
+      --shrink-rpath $out/lib/koreader/libs/*.so*
+
+    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
+    }
+
+    # ideally this should be the output of:
+    # git describe HEAD | xargs git show -s --format=format:"%cd" --date=short
+    echo "v${version}" > $out/lib/koreader/git-rev
+
+    runHook postInstall
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/koreader/koreader";
+    description =
+      "An ebook reader supporting PDF, DjVu, EPUB, FB2 and other formats";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ contrun neonfuz amjoseph ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
new file mode 100644
index 000000000000..24c83e296fac
--- /dev/null
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -0,0 +1,233 @@
+# The bad news: the contents of this file are updated by hand because
+# the upstream data are in "cmake syntax" for which there does not
+# seem to exist a non-executing parser.
+#
+# The good news: koreader's custom fetch-git-repository scripts will
+# check to see if the prefetched copy is at the expected commit or tag
+# name.  If it is not, then koreader will attempt to do the fetch over
+# the network itself, which will fail in a sandboxed build.
+#
+# TL;DR: the check (on version bumps) that this file is up-to-date
+# is automatic, but the process of making updates is not.
+{
+
+  #### vendored tarball repos ##################################
+
+  zlib = rec {
+    version = "1.2.11";
+    filename = "zlib-${version}.tar.gz";
+    url = "http://gentoo.osuosl.org/distfiles/${filename}";
+    hash = "sha256-w+Xp/dUATctUL+2l7k8P8HRGKLr47S3V1m+MoRl8saE=";
+  };
+  sqlite = rec {
+    filename = "sqlite-autoconf-3380200.tar.gz";
+    url = "https://www.sqlite.org/2022/${filename}";
+    hash = "sha256-55dKoUMLrWkKXp95pu5chJKtqCadxnWHWtD7dH18raQ=";
+  };
+  dropbear = rec {
+    version = "2018.76";
+    filename = "dropbear_${version}.orig.tar.bz2";
+    url = "http://deb.debian.org/debian/pool/main/d/dropbear/${filename}";
+    hash = "sha256-8vuRZ+yoz5NFal/B1Pr3CZAqOrcN1E41LzrLw//a6mU=";
+  };
+  gettext = rec {
+    version = "0.21";
+    filename = "gettext-${version}.tar.gz";
+    url = "http://ftpmirror.gnu.org/gettext/${filename}";
+    hash = "sha256-x30NoxAq7JwH9DZx5gYR6/+JqZbvFZSXzo5Z0HV4axI=";
+  };
+  libffi = rec {
+    version = "3.3";
+    filename = "libffi-${version}.tar.gz";
+    url = "https://sourceware.org/pub/libffi/${filename}";
+    hash = "sha256-cvunkicD3fp6Ao1ROsFahcjVTI1n9V+lpIAohdxlIFY=";
+  };
+
+  #### vendored git repos #######################################
+
+  curl = {
+    url = "https://github.com/curl/curl.git";
+    tag = "curl-7_80_0";
+    hash = "sha256-kzozc0Io+1f4UMivSV2IhzJDQXmad4wNhXN/Y2Lsg3Q=";
+  };
+  czmq = {
+    url = "https://github.com/zeromq/czmq.git";
+    rev = "2a0ddbc4b2dde623220d7f4980ddd60e910cfa78";
+    hash = "sha256-p4Cl2PLVgRQ0S4qr3VClJXjvAd2LUBU9oRUvOCfVnyw=";
+  };
+  djvulibre = {
+    url = "https://gitlab.com/koreader/djvulibre.git";
+    tag = "release.3.5.28";
+    hash = "sha256-J/FuNKAgBtpQHPywNVdQ1d44LRMUQJw3pK8+Ml2Ai+0=";
+  };
+  fbink = {
+    url = "https://github.com/NiLuJe/FBInk.git";
+    rev = "b7a81463502c8a445e85edd8e1903dca0ede7f5f";
+    hash = "sha256-eBb3Gm6QdkEKR5b+2NSsS7IXSM37yA1CRv4U0GpeI2c=";
+  };
+  freetype2 = {
+    url = "https://gitlab.com/koreader/freetype2.git";
+    tag = "VER-2-11-1";
+    hash = "sha256-UEn5Renp7EK9hTNRLiV7sec70zvY8mrLRwJoZ6aUJEE=";
+  };
+  fribidi = {
+    url = "https://github.com/fribidi/fribidi.git";
+    tag = "v1.0.11";
+    hash = "sha256-2y4oN02X88JG2h7366owwcYVkMJJFntgMDcNNmYYTGg=";
+  };
+  giflib = {
+    url = "https://gitlab.com/koreader/giflib.git";
+    tag = "5.1.4";
+    hash = "sha256-znbY4tliXHXVLBd8sTKrbglOdCUb7xhcCQsDDWcQfhw=";
+  };
+  glib = {
+    url = "https://github.com/GNOME/glib.git";
+    tag = "2.58.3";
+    hash = "sha256-KmJXCJ6h2QhPyK1axk+Y9+yJzO0wnCczcogopxGShJc=";
+  };
+  harfbuzz = {
+    url = "https://github.com/harfbuzz/harfbuzz.git";
+    tag = "3.0.0";
+    hash = "sha256-yRRr4RcnbwoZ1Hn3+zbbocKFyBSLYx/exaAHNGsPINA=";
+  };
+  kobo-usbms = {
+    url = "https://github.com/koreader/KoboUSBMS.git";
+    tag = "v1.3.1";
+    hash = "sha256-u2q4+yIL6fCnhk3jTyxc+Ihcjvt8v7n69E5CiGF4s5Q=";
+  };
+  leptonica = {
+    url = "https://github.com/DanBloomberg/leptonica.git";
+    tag = "1.74.1";
+    hash = "sha256-SDXKam768xvZZvTbXe3sssvZyeLEEiY97Vrzx8hoc6g=";
+  };
+  libjpeg-turbo = {
+    url = "https://github.com/libjpeg-turbo/libjpeg-turbo.git";
+    tag = "2.1.2";
+    hash = "sha256-npiO8l+9uXdFvgThgMKij6K3O4RPuQt2dXcFbA1AszM=";
+  };
+  libk2pdfopt = {
+    url = "https://github.com/koreader/libk2pdfopt.git";
+    rev = "24b7e6bc136667c98feaa1b519a99dd880b05ebe";
+    hash = "sha256-hwyucSELK8xOh0s6qj85FVmbn7IHEb/g/48qiLqKElY=";
+  };
+  libpng = {
+    url = "https://github.com/glennrp/libpng.git";
+    tag = "v1.6.37";
+    hash = "sha256-O/NsIIhjvJpp1Nl+Pj1GLJkR+nBqu+ymY5vcy/IU0GE=";
+  };
+  libunibreak = {
+    url = "https://github.com/adah1972/libunibreak.git";
+    tag = "libunibreak_4_3";
+    hash = "sha256-nd4i0JYVRPIpx2lCBjUEHcBEcpFno/ZtczoyH3SP46U=";
+  };
+  libzmq = {
+    url = "https://github.com/zeromq/libzmq";
+    rev = "883e95b22e0bffffa72312ea1fec76199afbe458";
+    hash = "sha256-R76EREtHsqcoKxKrgT8gfEf9pIWdLTBXvF9cDvjEf3E=";
+  };
+  lj-wpaclient = {
+    url = "https://github.com/koreader/lj-wpaclient.git";
+    rev = "4f95110298b89d80e762215331159657ae36b4ef";
+    hash = "sha256-hAd1Bqyg7S7ms50JO4m5RKzW41UHSBiYX/NJ6V4x9iY=";
+  };
+  lodepng = {
+    url = "https://github.com/lvandeve/lodepng.git";
+    rev = "5601b8272a6850b7c5d693dd0c0e16da50be8d8d";
+    hash = "sha256-dD8QoyOoGov6VENFNTXWRmen4nYYleoZ8+4TpICNSpo=";
+  };
+  lua-htmlparser = {
+    url = "https://github.com/msva/lua-htmlparser";
+    rev = "4f6437ebd123c3e552a595fc818fdd952888fff2";
+    hash = "sha256-FfAwUlH1/LjNIGNYP8TaToqjgfcY0knoXSRKYMDuggQ=";
+  };
+  luajit = {
+    url = "https://github.com/LuaJIT/LuaJIT";
+    rev = "20aea93915a0d31138cb00e17cc15eb849e3b806";
+    hash = "sha256-eV/HxLV46xXJgNEF1KKQcyeWdk2LtxUwKRBnNWzd4Cw=";
+  };
+  lua-rapidjson = {
+    url = "https://github.com/xpol/lua-rapidjson";
+    rev = "242b40c8eaceb0cc43bcab88309736461cac1234";
+    hash = "sha256-y/czEVPtCt4uN1n49Qi7BrgZmkG+SDXlM5D2GvvO2qg=";
+  };
+  luasec = {
+    url = "https://github.com/brunoos/luasec";
+    tag = "v1.1.0";
+    hash = "sha256-Op5huv75Rw1hqqtEjtadKWffrWv9Lov/gxcUXWOA7BM=";
+  };
+  luasocket = {
+    url = "https://github.com/diegonehab/luasocket";
+    rev = "5b18e475f38fcf28429b1cc4b17baee3b9793a62";
+    hash = "sha256-yu+AV0u8qrrvlNRefizhUJZsqgR9L64urxu0UAR+cAA=";
+  };
+  lua-Spore = {
+    url = "https://framagit.org/fperrad/lua-Spore";
+    tag = "0.3.3";
+    hash = "sha256-wb7ykJsndoq0DazHpfXieUcBBptowYqD/eTTN/EK/6g=";
+  };
+  minizip = {
+    url = "https://github.com/nmoinvaz/minizip";
+    rev = "0b46a2b4ca317b80bc53594688883f7188ac4d08";
+    hash = "sha256-P/3MMMGYDqD9NmkYvw/thKpUNa3wNOSlBBjANHSonAg=";
+  };
+  mupdf = {
+    url = "https://github.com/ArtifexSoftware/mupdf.git";
+    tag = "1.13.0";
+    hash = "sha256-pQejRon9fO9A1mhz3oLjBr1j4HveDLcQIWjR1/Rpy5Q=";
+  };
+  nanosvg = {
+    url = "https://github.com/memononen/nanosvg.git";
+    rev = "3cdd4a9d788695699799b37d492e45e2c3625790";
+    hash = "sha256-8/WT9t5AJCcat3ZYb9VJZwz0Uisb8TqNV2sU2YV6vBE=";
+  };
+  openssh = {
+    url = "https://github.com/openssh/openssh-portable.git";
+    tag = "V_8_6_P1";
+    hash = "sha256-yjIpSbe5pt9sEV2MZYGztxejg/aBFfKO8ieRvoLN2KA=";
+  };
+  openssl = {
+    url = "https://github.com/openssl/openssl.git";
+    tag = "OpenSSL_1_1_1l";
+    hash = "sha256-NGk1K/cY3pciooYVTLX8l3eJz7KB2Ojvtds1HAP5mWY=";
+  };
+  popen-noshell = {
+    url = "https://github.com/famzah/popen-noshell.git";
+    rev = "e715396a4951ee91c40a98d2824a130f158268bb";
+    hash = "sha256-JeBZMsg6ZUGSnyZ4eds4w63gM/L73EsAnLaHOPpL6iM=";
+  };
+  sdcv = {
+    url = "https://github.com/Dushistov/sdcv.git";
+    rev = "d054adb37c635ececabc31b147c968a480d1891a";
+    hash = "sha256-mJ9LrQ/l0SRmueg+IfGnS0NcNheGdOZ2Gl7KMFiK6is=";
+  };
+  tar = {
+    url = "http://ftpmirror.gnu.org/tar/tar-1.34.tar.gz";
+    hash = "sha256-A9kIz1doz+a3rViMkhxu0hrKv7K3m3iNEzBFNQdkeu0=";
+    filename = "tar-1.34.tar.gz";
+  };
+  tesseract = {
+    url = "https://github.com/tesseract-ocr/tesseract.git";
+    rev = "60176fc5ae5e7f6bdef60c926a4b5ea03de2bfa7";
+    hash = "sha256-FQvlrJ+Uy7+wtUxBuS5NdoToUwNRhYw2ju8Ya8MLyQw=";
+  };
+  turbo = {
+    url = "https://github.com/kernelsauce/turbo";
+    tag = "v2.1.3";
+    hash = "sha256-vBRkFdc5a0FIt15HBz3TnqMZ+GGsqjEefnfJEpuVTBs=";
+  };
+  utf8proc = {
+    url = "https://github.com/JuliaStrings/utf8proc.git";
+    tag = "v2.6.1";
+    hash = "sha256-h6MVgyNFM4t6Ay0m9gAKIE1HF9qlW9Xl0nr+maMyDP8=";
+  };
+  zstd = {
+    url = "https://github.com/facebook/zstd.git";
+    tag = "v1.5.0";
+    hash = "sha256-R+Y10gd3GE17AJ5zIXGI4tuOdyCikdZXwbkMllAHjEU=";
+  };
+  zsync2 = {
+    url = "https://github.com/NiLuJe/zsync2.git";
+    rev = "e618d18f6a7cbf350cededa17ddfe8f76bdf0b5c";
+    hash = "sha256-S0vxCON1l6S+NWlnRPfm7R07DVkvkG+6QW5LNvXBlA8=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 406af6ebf9bc..d3aa4c3f0311 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24622,6 +24622,7 @@ with pkgs;
     inherit (libsForQt5.kdeFrameworks) breeze-icons;
   };
 
+  koreader = callPackage ../applications/misc/koreader {};
   koreader-bin = callPackage ../applications/misc/koreader/bin.nix {};
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
