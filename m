From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpdecimal: init at 2.5.1
Date: Sat, 07 Aug 2021 13:05:35 +0000
Message-ID: <133016.patch.41d2e807629c@nixpkgs.nixlore.dev>
In-Reply-To: <133016@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016/commits/41d2e807629c9dd9e087b086056066f58582c4ed
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/mpdecimal/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/mpdecimal/default.nix

diff --git a/pkgs/development/libraries/mpdecimal/default.nix b/pkgs/development/libraries/mpdecimal/default.nix
new file mode 100644
index 000000000000..224fd4985988
--- /dev/null
+++ b/pkgs/development/libraries/mpdecimal/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mpdecimal";
+  version = "2.5.1";
+
+  src = fetchurl {
+    url = "https://www.bytereef.org/software/mpdecimal/releases/mpdecimal-${version}.tar.gz";
+    sha256 = "9f9cd4c041f99b5c49ffb7b59d9f12d95b683d88585608aa56a6307667b2b21f";
+  };
+
+  configurePlatforms = [ "build" "host" ];
+
+  configureFlags = [
+    # linking the shared objects with our binutils wrapper doesn't work
+    # as flags end up getting passed which ld doesn't understand
+    "LD=$(CC)"
+  ];
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = {
+    description = "package for correctly-rounded arbitrary precision decimal floating point arithmetic";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.sternenseemann ];
+    homepage = "https://www.bytereef.org/mpdecimal/index.html";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cc2683f898d..8ee059f907b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17705,6 +17705,8 @@ in
 
   mosquitto = callPackage ../servers/mqtt/mosquitto { };
 
+  mpdecimal = callPackage ../development/libraries/mpdecimal { };
+
   mps = callPackage ../development/libraries/mps { };
 
   libmpeg2 = callPackage ../development/libraries/libmpeg2 { };
