From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ipfs: prepare to add 0.7 in addition
Date: Fri, 16 Oct 2020 04:19:23 +0000
Message-ID: <100676.patch.27949d611a7c@nixpkgs.nixlore.dev>
In-Reply-To: <100676@nixpkgs.nixlore.dev>
References: <100676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100676/commits/27949d611a7cca14e21438df725f7c6356f458ac
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ipfs/0.6.nix     | 45 +++++++++++++++++++
 pkgs/applications/networking/ipfs/0.7.nix     | 45 +++++++++++++++++++
 pkgs/applications/networking/ipfs/default.nix | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 91 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/applications/networking/ipfs/0.6.nix
 create mode 100644 pkgs/applications/networking/ipfs/0.7.nix
 delete mode 100644 pkgs/applications/networking/ipfs/default.nix

diff --git a/pkgs/applications/networking/ipfs/0.6.nix b/pkgs/applications/networking/ipfs/0.6.nix
new file mode 100644
index 000000000000..5d1289edc333
--- /dev/null
+++ b/pkgs/applications/networking/ipfs/0.6.nix
@@ -0,0 +1,45 @@
+{ stdenv, buildGoModule, fetchurl, nixosTests }:
+
+buildGoModule rec {
+  pname = "ipfs";
+  version = "0.6.0";
+  rev = "v${version}";
+
+  # go-ipfs makes changes to it's source tarball that don't match the git source.
+  src = fetchurl {
+    url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
+    sha256 = "14bgq2j2bjjy0pspy2lsj5dm3w9rmfha0l8kyq5ig86yhc4nzn80";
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
diff --git a/pkgs/applications/networking/ipfs/0.7.nix b/pkgs/applications/networking/ipfs/0.7.nix
new file mode 100644
index 000000000000..5d1289edc333
--- /dev/null
+++ b/pkgs/applications/networking/ipfs/0.7.nix
@@ -0,0 +1,45 @@
+{ stdenv, buildGoModule, fetchurl, nixosTests }:
+
+buildGoModule rec {
+  pname = "ipfs";
+  version = "0.6.0";
+  rev = "v${version}";
+
+  # go-ipfs makes changes to it's source tarball that don't match the git source.
+  src = fetchurl {
+    url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
+    sha256 = "14bgq2j2bjjy0pspy2lsj5dm3w9rmfha0l8kyq5ig86yhc4nzn80";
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
diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
deleted file mode 100644
index 5d1289edc333..000000000000
--- a/pkgs/applications/networking/ipfs/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c56d2d9007d..173285897958 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4557,7 +4557,7 @@ in
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  ipfs = callPackage ../applications/networking/ipfs {
+  ipfs = callPackage ../applications/networking/ipfs/0.6.nix {
     buildGoModule = buildGo114Module;
   };
   ipfs-migrator = callPackage ../applications/networking/ipfs-migrator { };
