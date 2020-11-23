From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "influxdb2: init at v2.0.2 (#104484)"
Date: Mon, 23 Nov 2020 19:55:48 +0000
Message-ID: <104702.patch.fbc4af5725bb@nixpkgs.nixlore.dev>
In-Reply-To: <104702@nixpkgs.nixlore.dev>
References: <104702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104702/commits/fbc4af5725bb8e3449ac84bffb870a3f4047220b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ecbe92e57616a22f8c4ec50a7f3832f28972dd79.
---
 pkgs/servers/nosql/influxdb2/default.nix | 123 -----------------------
 pkgs/top-level/all-packages.nix          |   1 -
 2 files changed, 124 deletions(-)
 delete mode 100644 pkgs/servers/nosql/influxdb2/default.nix

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
deleted file mode 100644
index a0dee4cd5f13..000000000000
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ buildGoModule
-, buildGoPackage
-, fetchFromGitHub
-, go-bindata
-, lib
-, llvmPackages
-, mkYarnPackage
-, pkg-config
-, rustPlatform
-, ... }:
-let
-  version = "2.0.2";
-  shorthash = "84496e507a"; # git rev-parse HEAD with 2.0.2 checked out
-  libflux_version = "0.95.0";
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "influxdb";
-    rev = "v${version}";
-    sha256 = "05s09crqgbyfdck33zwax5l47jpc4wh04yd8zsm658iksdgzpmnn";
-  };
-
-  ui = mkYarnPackage {
-    src = src;
-    packageJSON = "${src}/ui/package.json";
-    yarnLock = "${src}/ui/yarn.lock";
-    configurePhase = ''
-      cp -r $node_modules ui/node_modules
-      rsync -r $node_modules/../deps/chronograf-ui/node_modules/ ui/node_modules
-    '';
-    INFLUXDB_SHA = shorthash;
-    buildPhase = ''
-      pushd ui
-      yarn build:ci
-      popd
-    '';
-    installPhase = ''
-      mv ui/build $out
-    '';
-    distPhase = "true";
-  };
-
-  flux = rustPlatform.buildRustPackage {
-    pname = "libflux";
-    version = "v${libflux_version}";
-    src = fetchFromGitHub {
-      owner = "influxdata";
-      repo = "flux";
-      rev = "v${libflux_version}";
-      sha256 = "07jz2nw3zswg9f4p5sb5r4hpg3n4qibjcgs9sk9csns70h5rp9j3";
-    };
-    sourceRoot = "source/libflux";
-    cargoSha256 = "0y5xjkqpaxp9qq1qj39zw3mnvkbbb9g4fa5cli77nhfwz288xx6h";
-    nativeBuildInputs = [ llvmPackages.libclang ];
-    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-    pkgcfg = ''
-      Name: flux
-      Version: ${libflux_version}
-      Description: Library for the InfluxData Flux engine
-      Cflags: -I/out/include
-      Libs: -L/out/lib -lflux -ldl -lpthread
-    '';
-    passAsFile = [ "pkgcfg" ];
-    postInstall = ''
-      mkdir -p $out/include $out/pkgconfig
-      cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
-      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
-        --replace /out $out
-    '';
-  };
-
-  # Can't use the nixpkgs version of go-bindata, it's an ancient
-  # ancestor of this more modern one.
-  bindata = buildGoPackage {
-    pname = "go-bindata";
-    version = "v3.22.0";
-    src = fetchFromGitHub {
-      owner = "kevinburke";
-      repo = "go-bindata";
-      rev = "v3.22.0";
-      sha256 = "10dq77dml5jvvq2jkdq81a9yjg7rncq8iw8r84cc3dz6l9hxzj0x";
-    };
-
-    goPackagePath = "github.com/kevinburke/go-bindata";
-    subPackages = [ "go-bindata" ];
-  };
-in buildGoModule {
-  pname = "influxdb";
-  version = version;
-  src = src;
-
-  nativeBuildInputs = [ bindata pkg-config ];
-
-  vendorSha256 = "0lviz7l5zbghyfkp0lvlv8ykpak5hhkfal8d7xwvpsm8q3sghc8a";
-  subPackages = [ "cmd/influxd" "cmd/influx" ];
-
-  PKG_CONFIG_PATH = "${flux}/pkgconfig";
-  # We have to run a bunch of go:generate commands to embed the UI
-  # assets into the source code. Ideally we'd run `make generate`, but
-  # that ends up running a ton of non-hermetic stuff. Instead, we find
-  # the relevant go:generate directives, and run them by hand without
-  # breaking hermeticity.
-  preBuild = ''
-    ln -s ${ui} ui/build
-    grep -RI -e 'go:generate.*go-bindata' | cut -f1 -d: | while read -r filename; do
-      sed -i -e 's/go:generate.*go-bindata/go:generate go-bindata/' $filename
-      pushd $(dirname $filename)
-      go generate
-      popd
-    done
-    export buildFlagsArray=(
-      -tags="assets"
-      -ldflags="-X main.commit=${shorthash} -X main.version=${version}"
-    )
-  '';
-
-  meta = with lib; {
-    description = "An open-source distributed time series database";
-    license = licenses.mit;
-    homepage = "https://influxdata.com/";
-    maintainers = with maintainers; [ danderson ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5ec64155f0e..7e32adfa668b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17242,7 +17242,6 @@ in
   };
 
   influxdb = callPackage ../servers/nosql/influxdb { };
-  influxdb2 = callPackage ../servers/nosql/influxdb2 { };
 
   mysql57 = callPackage ../servers/sql/mysql/5.7.x.nix {
     inherit (darwin) cctools developer_cmds;
