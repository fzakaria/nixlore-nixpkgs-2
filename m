From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] urbit: make ivory-header standalone
Date: Sat, 31 Dec 2022 11:16:50 +0000
Message-ID: <208483.patch.c24afac087f9@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/c24afac087f93fb284987bb7c7193e9afd84d3c7
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix      |  8 ++----
 pkgs/misc/urbit/ivory-header.nix | 25 +++++++++++++++++++
 pkgs/misc/urbit/pill/ivory.nix   | 42 --------------------------------
 pkgs/misc/urbit/pill/ivory.sh    | 40 ------------------------------
 pkgs/misc/urbit/urbit.nix        |  2 +-
 5 files changed, 28 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/misc/urbit/ivory-header.nix
 delete mode 100644 pkgs/misc/urbit/pill/ivory.nix
 delete mode 100644 pkgs/misc/urbit/pill/ivory.sh

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index cb4aed20ebf9..0a5fc71cf514 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -26,11 +26,7 @@
   murmur3 = callPackage ./murmur3.nix {
     inherit sources;
   };
-  ivory = callPackage ./pill/ivory.nix {
-    arvo = false;
-    solid = false;
-    urbit = false;
-    bootFakeShip = false;
+  ivory-header = callPackage ./ivory-header.nix {
     inherit urbit-src;
     inherit fetchGitHubLFS;
   };
@@ -67,7 +63,7 @@
   zlib-static-osx = zlib;
   urbit = callPackage ./urbit.nix {
     inherit urbit-src libsigsegv curlUrbit zlib-static-osx h2o lmdb;
-    inherit ent openssl-static-osx ca-bundle ivory murmur3 softfloat3 urcrypt;
+    inherit ent openssl-static-osx ca-bundle ivory-header murmur3 softfloat3 urcrypt;
   };
   urcrypt = callPackage ./urcrypt.nix {
     inherit urbit-src;
diff --git a/pkgs/misc/urbit/ivory-header.nix b/pkgs/misc/urbit/ivory-header.nix
new file mode 100644
index 000000000000..bec329ee5baa
--- /dev/null
+++ b/pkgs/misc/urbit/ivory-header.nix
@@ -0,0 +1,25 @@
+{ urbit-src, lib, stdenvNoCC, fetchGitHubLFS, curl, xxd }:
+
+let
+  lfs = fetchGitHubLFS {
+    src = /.
+      + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill";
+  };
+in stdenvNoCC.mkDerivation {
+  name = "ivory-header";
+  src = lfs;
+  nativeBuildInputs = [ xxd ];
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    file=u3_Ivory.pill
+
+    header "writing $file"
+
+    mkdir -p $out/include
+    cat $src > $file
+    xxd -i $file > $out/include/ivory_impl.h
+  '';
+
+  preferLocalBuild = true;
+}
diff --git a/pkgs/misc/urbit/pill/ivory.nix b/pkgs/misc/urbit/pill/ivory.nix
deleted file mode 100644
index 32a97a7d28f8..000000000000
--- a/pkgs/misc/urbit/pill/ivory.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ urbit-src, lib, stdenvNoCC, fetchGitHubLFS, bootFakeShip, solid, urbit, arvo, curl, xxd
-, withRopsten ? false }:
-
-let
-
-  lfs = fetchGitHubLFS { src = /. + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill"; };
-
-in {
-  build = import ./builder.nix {
-    inherit stdenvNoCC urbit curl;
-
-    name = "ivory" + lib.optionalString withRopsten "-ropsten";
-    builder = ./ivory.sh;
-    arvo = if withRopsten then arvo.ropsten else arvo;
-    pier = bootFakeShip {
-      inherit urbit;
-
-      pill = solid.lfs;
-      ship = "zod";
-    };
-  };
-
-  # The hexdump of the `.lfs` pill contents as a C header.
-  header = stdenvNoCC.mkDerivation {
-    name = "ivory-header";
-    src = lfs;
-    nativeBuildInputs = [ xxd ];
-    phases = [ "installPhase" ];
-
-    installPhase = ''
-      file=u3_Ivory.pill
-
-      header "writing $file"
-
-      mkdir -p $out/include
-      cat $src > $file
-      xxd -i $file > $out/include/ivory_impl.h
-    '';
-
-    preferLocalBuild = true;
-  };
-} // lib.optionalAttrs (!withRopsten) { inherit lfs; }
diff --git a/pkgs/misc/urbit/pill/ivory.sh b/pkgs/misc/urbit/pill/ivory.sh
deleted file mode 100644
index cd44c52fa7a0..000000000000
--- a/pkgs/misc/urbit/pill/ivory.sh
+++ /dev/null
@@ -1,40 +0,0 @@
-source $stdenv/setup
-
-set -euo pipefail
-
-cp -r $src ./pier
-chmod -R u+rw ./pier
-
-urbit -d ./pier
-
-cleanup () {
-  if [ -f ./pier/.vere.lock ]; then
-    kill $(< ./pier/.vere.lock) || true
-  fi
-}
-
-trap cleanup EXIT
-
-header "running +ivory"
-
-port=$(cat ./pier/.http.ports | grep loopback | tr -s ' ' '\n' | head -n 1)
-
-lensa() {
-  # -f elided, this can hit server-side timeouts
-  curl -s                                                              \
-    --data "{\"source\":{\"dojo\":\"$2\"},\"sink\":{\"app\":\"$1\"}}"  \
-    "http://localhost:$port" | xargs printf %s | sed 's/\\n/\n/g'
-}
-
-lensf() {
-  # -f elided, this can hit server-side timeouts
-  d=$(echo $1 | sed 's/\./\//g')
-  curl -sJO                                                                   \
-    --data "{\"source\":{\"dojo\":\"$2\"},\"sink\":{\"output-pill\":\"$d\"}}" \
-    "http://localhost:$port"
-}
-
-lensf ivory.pill '+ivory'
-lensa hood '+hood/exit'
-
-stopNest
diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index 077bc44a24a4..7d07c3c5a1ff 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -38,7 +38,7 @@ in stdenv.mkDerivation {
     ent
     gmp
     h2o
-    ivory.header
+    ivory-header
     libsigsegv
     libuv
     lmdb
