From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap: hide for yet unsupported platforms
Date: Sun, 08 Oct 2023 15:55:46 +0000
Message-ID: <259786.patch.42e11c898ab9@nixpkgs.nixlore.dev>
In-Reply-To: <259786@nixpkgs.nixlore.dev>
References: <259786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259786/commits/42e11c898ab9a06304b5177fa82bef5399748bf0
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks evaluation for other platforms being visible so only
show the package set for supported platforms
---
 .../linux/minimal-bootstrap/default.nix       | 436 +++++++++---------
 1 file changed, 220 insertions(+), 216 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 2e48c91ca3d8..45eb3e540ef7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -6,219 +6,223 @@
 , checkMeta
 }:
 
-lib.makeScope
-  # Prevent using top-level attrs to protect against introducing dependency on
-  # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
-  # declared here.
-  (extra: lib.callPackageWith ({ inherit lib config buildPlatform hostPlatform fetchurl checkMeta; } // extra))
-  (self: with self; {
-
-    bash_2_05 = callPackage ./bash/2.nix { tinycc = tinycc-mes; };
-
-    bash = callPackage ./bash {
-      bootBash = bash_2_05;
-      tinycc = tinycc-musl;
-      coreutils = coreutils-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    binutils = callPackage ./binutils {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    bzip2 = callPackage ./bzip2 {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
-    coreutils-musl = callPackage ./coreutils/musl.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    diffutils = callPackage ./diffutils {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    findutils = callPackage ./findutils {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    gawk-mes = callPackage ./gawk/mes.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-      gnused = gnused-mes;
-    };
-
-    gawk = callPackage ./gawk {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-      bootGawk = gawk-mes;
-    };
-
-    gcc2 = callPackage ./gcc/2.nix {
-      bash = bash_2_05;
-      gcc = gcc2-mes;
-      glibc = glibc22;
-    };
-    gcc2-mes = callPackage ./gcc/2.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-      mesBootstrap = true;
-    };
-
-    gcc46 = callPackage ./gcc/4.6.nix {
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-      # FIXME: not sure why new gawk doesn't work
-      gawk = gawk-mes;
-    };
-    gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
-      gcc = gcc46;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-      # FIXME: not sure why new gawk doesn't work
-      gawk = gawk-mes;
-    };
-
-    inherit (callPackage ./glibc {
-      bash = bash_2_05;
-      gnused = gnused-mes;
-    }) glibc22;
-
-    gnugrep = callPackage ./gnugrep {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-    };
-
-    gnumake = callPackage ./gnumake { tinycc = tinycc-mes; };
-
-    gnumake-musl = callPackage ./gnumake/musl.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gawk = gawk-mes;
-      gnumakeBoot = gnumake;
-    };
-
-    gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
-
-    gnused = callPackage ./gnused {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnused = gnused-mes;
-    };
-    gnused-mes = callPackage ./gnused/mes.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-    };
-
-    gnutar = callPackage ./gnutar/mes.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-      gnused = gnused-mes;
-    };
-
-    gnutar-musl = callPackage ./gnutar/musl.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnused = gnused-mes;
-    };
-
-    gzip = callPackage ./gzip {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-      gnused = gnused-mes;
-    };
-
-    heirloom = callPackage ./heirloom {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-    };
-
-    heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
-
-    linux-headers = callPackage ./linux-headers { bash = bash_2_05; };
-
-    ln-boot = callPackage ./ln-boot { };
-
-    mes = lib.recurseIntoAttrs (callPackage ./mes { });
-    mes-libc = callPackage ./mes/libc.nix { };
-
-    musl11 = callPackage ./musl/1.1.nix {
-      bash = bash_2_05;
-      tinycc = tinycc-mes;
-      gnused = gnused-mes;
-    };
-
-    musl = callPackage ./musl {
-      gcc = gcc46;
-      gnumake = gnumake-musl;
-    };
-
-    stage0-posix = callPackage ./stage0-posix { };
-
-    inherit (self.stage0-posix) kaem m2libc mescc-tools mescc-tools-extra;
-
-    tinycc-bootstrappable = lib.recurseIntoAttrs (callPackage ./tinycc/bootstrappable.nix { });
-    tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
-    tinycc-musl = lib.recurseIntoAttrs (callPackage ./tinycc/musl.nix {
-      bash = bash_2_05;
-      musl = musl11;
-    });
-
-    xz = callPackage ./xz {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
-      gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-    };
-
-    inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
-
-    test = kaem.runCommand "minimal-bootstrap-test" {} ''
-      echo ${bash.tests.get-version}
-      echo ${bash_2_05.tests.get-version}
-      echo ${binutils.tests.get-version}
-      echo ${bzip2.tests.get-version}
-      echo ${coreutils-musl.tests.get-version}
-      echo ${diffutils.tests.get-version}
-      echo ${findutils.tests.get-version}
-      echo ${gawk-mes.tests.get-version}
-      echo ${gawk.tests.get-version}
-      echo ${gcc2.tests.get-version}
-      echo ${gcc2-mes.tests.get-version}
-      echo ${gcc46.tests.get-version}
-      echo ${gcc46-cxx.tests.hello-world}
-      echo ${gnugrep.tests.get-version}
-      echo ${gnused.tests.get-version}
-      echo ${gnused-mes.tests.get-version}
-      echo ${gnutar.tests.get-version}
-      echo ${gnutar-musl.tests.get-version}
-      echo ${gzip.tests.get-version}
-      echo ${heirloom.tests.get-version}
-      echo ${mes.compiler.tests.get-version}
-      echo ${musl.tests.hello-world}
-      echo ${tinycc-mes.compiler.tests.chain}
-      echo ${tinycc-musl.compiler.tests.hello-world}
-      echo ${xz.tests.get-version}
-      mkdir ''${out}
-    '';
-  })
+let
+  inherit (import ./stage0-posix/platforms.nix { inherit lib hostPlatform; }) platforms;
+in
+lib.optionalAttrs (lib.any (lib.meta.platformMatch hostPlatform) platforms) (
+  lib.makeScope
+    # Prevent using top-level attrs to protect against introducing dependency on
+    # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
+    # declared here.
+    (extra: lib.callPackageWith ({ inherit lib config buildPlatform hostPlatform fetchurl checkMeta; } // extra))
+    (self: with self; {
+
+      bash_2_05 = callPackage ./bash/2.nix { tinycc = tinycc-mes; };
+
+      bash = callPackage ./bash {
+        bootBash = bash_2_05;
+        tinycc = tinycc-musl;
+        coreutils = coreutils-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      binutils = callPackage ./binutils {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      bzip2 = callPackage ./bzip2 {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
+      coreutils-musl = callPackage ./coreutils/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      diffutils = callPackage ./diffutils {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      findutils = callPackage ./findutils {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      gawk-mes = callPackage ./gawk/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      gawk = callPackage ./gawk {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+        bootGawk = gawk-mes;
+      };
+
+      gcc2 = callPackage ./gcc/2.nix {
+        bash = bash_2_05;
+        gcc = gcc2-mes;
+        glibc = glibc22;
+      };
+      gcc2-mes = callPackage ./gcc/2.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        mesBootstrap = true;
+      };
+
+      gcc46 = callPackage ./gcc/4.6.nix {
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+        # FIXME: not sure why new gawk doesn't work
+        gawk = gawk-mes;
+      };
+      gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
+        gcc = gcc46;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+        # FIXME: not sure why new gawk doesn't work
+        gawk = gawk-mes;
+      };
+
+      inherit (callPackage ./glibc {
+        bash = bash_2_05;
+        gnused = gnused-mes;
+      }) glibc22;
+
+      gnugrep = callPackage ./gnugrep {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+      };
+
+      gnumake = callPackage ./gnumake { tinycc = tinycc-mes; };
+
+      gnumake-musl = callPackage ./gnumake/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gawk = gawk-mes;
+        gnumakeBoot = gnumake;
+      };
+
+      gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
+
+      gnused = callPackage ./gnused {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnused = gnused-mes;
+      };
+      gnused-mes = callPackage ./gnused/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+      };
+
+      gnutar = callPackage ./gnutar/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      gnutar-musl = callPackage ./gnutar/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnused = gnused-mes;
+      };
+
+      gzip = callPackage ./gzip {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      heirloom = callPackage ./heirloom {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+      };
+
+      heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
+
+      linux-headers = callPackage ./linux-headers { bash = bash_2_05; };
+
+      ln-boot = callPackage ./ln-boot { };
+
+      mes = lib.recurseIntoAttrs (callPackage ./mes { });
+      mes-libc = callPackage ./mes/libc.nix { };
+
+      musl11 = callPackage ./musl/1.1.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      musl = callPackage ./musl {
+        gcc = gcc46;
+        gnumake = gnumake-musl;
+      };
+
+      stage0-posix = callPackage ./stage0-posix { };
+
+      inherit (self.stage0-posix) kaem m2libc mescc-tools mescc-tools-extra;
+
+      tinycc-bootstrappable = lib.recurseIntoAttrs (callPackage ./tinycc/bootstrappable.nix { });
+      tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
+      tinycc-musl = lib.recurseIntoAttrs (callPackage ./tinycc/musl.nix {
+        bash = bash_2_05;
+        musl = musl11;
+      });
+
+      xz = callPackage ./xz {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
+
+      test = kaem.runCommand "minimal-bootstrap-test" { } ''
+        echo ${bash.tests.get-version}
+        echo ${bash_2_05.tests.get-version}
+        echo ${binutils.tests.get-version}
+        echo ${bzip2.tests.get-version}
+        echo ${coreutils-musl.tests.get-version}
+        echo ${diffutils.tests.get-version}
+        echo ${findutils.tests.get-version}
+        echo ${gawk-mes.tests.get-version}
+        echo ${gawk.tests.get-version}
+        echo ${gcc2.tests.get-version}
+        echo ${gcc2-mes.tests.get-version}
+        echo ${gcc46.tests.get-version}
+        echo ${gcc46-cxx.tests.hello-world}
+        echo ${gnugrep.tests.get-version}
+        echo ${gnused.tests.get-version}
+        echo ${gnused-mes.tests.get-version}
+        echo ${gnutar.tests.get-version}
+        echo ${gnutar-musl.tests.get-version}
+        echo ${gzip.tests.get-version}
+        echo ${heirloom.tests.get-version}
+        echo ${mes.compiler.tests.get-version}
+        echo ${musl.tests.hello-world}
+        echo ${tinycc-mes.compiler.tests.chain}
+        echo ${tinycc-musl.compiler.tests.hello-world}
+        echo ${xz.tests.get-version}
+        mkdir ''${out}
+      '';
+    }))
