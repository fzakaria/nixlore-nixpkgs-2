From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs: refactor {0.6, 0.7} -> 0.7
Date: Sun, 01 Nov 2020 22:44:02 +0000
Message-ID: <102400.patch.307d27ceafb0@nixpkgs.nixlore.dev>
In-Reply-To: <102400@nixpkgs.nixlore.dev>
References: <102400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102400/commits/307d27ceafb04bd0ebfb93ad528f06aa8643e464
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync with `master` branch to avoid 20.09 having multiple versions of IPFS.
---
 pkgs/applications/networking/ipfs/0.6.nix     | 45 -------------------
 pkgs/applications/networking/ipfs/0.7.nix     | 45 -------------------
 pkgs/applications/networking/ipfs/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +---
 4 files changed, 46 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/networking/ipfs/0.6.nix
 delete mode 100644 pkgs/applications/networking/ipfs/0.7.nix
 create mode 100644 pkgs/applications/networking/ipfs/default.nix

diff --git a/pkgs/applications/networking/ipfs/0.6.nix b/pkgs/applications/networking/ipfs/0.6.nix
deleted file mode 100644
index 5d1289edc333..000000000000
--- a/pkgs/applications/networking/ipfs/0.6.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv, buildGoModule, fetchurl, nixosTests }:
-
-buildGoModule rec {
-  pname = "ipfs";
-  version = "0.6.0";
-  rev = "v${version}";
-
-  # go-ipfs makes changes to it's source tarball that don't match the git source.
-  src = fetchurl {
-    url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
-    sha256 = "14bgq2j2bjjy0pspy2lsj5dm3w9rmfha0l8kyq5ig86yhc4nzn80";
-  };
-
-  # tarball contains multiple files/directories
-  postUnpack = ''
-    mkdir ipfs-src
-    shopt -s extglob
-    mv !(ipfs-src) ipfs-src || true
-    cd ipfs-src
-  '';
-
-  sourceRoot = ".";
-
-  subPackages = [ "cmd/ipfs" ];
-
-  passthru.tests.ipfs = nixosTests.ipfs;
-
-  vendorSha256 = null;
-
-  postInstall = ''
-    install --mode=444 -D misc/systemd/ipfs.service $out/etc/systemd/system/ipfs.service
-    install --mode=444 -D misc/systemd/ipfs-api.socket $out/etc/systemd/system/ipfs-api.socket
-    install --mode=444 -D misc/systemd/ipfs-gateway.socket $out/etc/systemd/system/ipfs-gateway.socket
-    substituteInPlace $out/etc/systemd/system/ipfs.service \
-      --replace /usr/bin/ipfs $out/bin/ipfs
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A global, versioned, peer-to-peer filesystem";
-    homepage = "https://ipfs.io/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ fpletz ];
-  };
-}
diff --git a/pkgs/applications/networking/ipfs/0.7.nix b/pkgs/applications/networking/ipfs/0.7.nix
deleted file mode 100644
index 01e808a9e725..000000000000
--- a/pkgs/applications/networking/ipfs/0.7.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv, buildGoModule, fetchurl, nixosTests }:
-
-buildGoModule rec {
-  pname = "ipfs";
-  version = "0.7.0";
-  rev = "v${version}";
-
-  # go-ipfs makes changes to it's source tarball that don't match the git source.
-  src = fetchurl {
-    url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
-    sha256 = "1fkzwm4qxxpmbjammk6s5qcyjxivfa0ydqz4mpz1w756c4jq0jf3";
-  };
-
-  # tarball contains multiple files/directories
-  postUnpack = ''
-    mkdir ipfs-src
-    shopt -s extglob
-    mv !(ipfs-src) ipfs-src || true
-    cd ipfs-src
-  '';
-
-  sourceRoot = ".";
-
-  subPackages = [ "cmd/ipfs" ];
-
-  passthru.tests.ipfs = nixosTests.ipfs;
-
-  vendorSha256 = null;
-
-  postInstall = ''
-    install --mode=444 -D misc/systemd/ipfs.service $out/etc/systemd/system/ipfs.service
-    install --mode=444 -D misc/systemd/ipfs-api.socket $out/etc/systemd/system/ipfs-api.socket
-    install --mode=444 -D misc/systemd/ipfs-gateway.socket $out/etc/systemd/system/ipfs-gateway.socket
-    substituteInPlace $out/etc/systemd/system/ipfs.service \
-      --replace /usr/bin/ipfs $out/bin/ipfs
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A global, versioned, peer-to-peer filesystem";
-    homepage = "https://ipfs.io/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ fpletz ];
-  };
-}
diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
new file mode 100644
index 000000000000..01e808a9e725
--- /dev/null
+++ b/pkgs/applications/networking/ipfs/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, buildGoModule, fetchurl, nixosTests }:
+
+buildGoModule rec {
+  pname = "ipfs";
+  version = "0.7.0";
+  rev = "v${version}";
+
+  # go-ipfs makes changes to it's source tarball that don't match the git source.
+  src = fetchurl {
+    url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
+    sha256 = "1fkzwm4qxxpmbjammk6s5qcyjxivfa0ydqz4mpz1w756c4jq0jf3";
+  };
+
+  # tarball contains multiple files/directories
+  postUnpack = ''
+    mkdir ipfs-src
+    shopt -s extglob
+    mv !(ipfs-src) ipfs-src || true
+    cd ipfs-src
+  '';
+
+  sourceRoot = ".";
+
+  subPackages = [ "cmd/ipfs" ];
+
+  passthru.tests.ipfs = nixosTests.ipfs;
+
+  vendorSha256 = null;
+
+  postInstall = ''
+    install --mode=444 -D misc/systemd/ipfs.service $out/etc/systemd/system/ipfs.service
+    install --mode=444 -D misc/systemd/ipfs-api.socket $out/etc/systemd/system/ipfs-api.socket
+    install --mode=444 -D misc/systemd/ipfs-gateway.socket $out/etc/systemd/system/ipfs-gateway.socket
+    substituteInPlace $out/etc/systemd/system/ipfs.service \
+      --replace /usr/bin/ipfs $out/bin/ipfs
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A global, versioned, peer-to-peer filesystem";
+    homepage = "https://ipfs.io/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ fpletz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aaa5d59a663..176c4826746d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4556,13 +4556,7 @@ in
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  ipfs = ipfs_0_6;
-  ipfs_latest = ipfs_0_7;
-  ipfs_0_6 = callPackage ../applications/networking/ipfs/0.6.nix {
-    buildGoModule = buildGo114Module;
-  };
-  ipfs_0_7 = callPackage ../applications/networking/ipfs/0.7.nix { };
-
+  ipfs = callPackage ../applications/networking/ipfs { };
   ipfs-migrator = callPackage ../applications/networking/ipfs-migrator { };
   ipfs-cluster = callPackage ../applications/networking/ipfs-cluster {
     buildGoModule = buildGo114Module;
