From: "Carlos Fernandez Sanz" <carlos@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpromhttp: init at 0.1.1
Date: Tue, 23 Jun 2020 01:00:24 +0000
Message-ID: <91323.patch.e39f68111621@nixpkgs.nixlore.dev>
In-Reply-To: <91323@nixpkgs.nixlore.dev>
References: <91323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91323/commits/e39f681116211ea92f698c60a5d376517c90fa37
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpromhttp/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/libpromhttp/default.nix

diff --git a/pkgs/development/libraries/libpromhttp/default.nix b/pkgs/development/libraries/libpromhttp/default.nix
new file mode 100644
index 000000000000..710e08e43305
--- /dev/null
+++ b/pkgs/development/libraries/libpromhttp/default.nix
@@ -0,0 +1,50 @@
+{ gccStdenv
+, fetchFromGitHub
+, cmake
+, libmicrohttpd
+, libprom
+, fetchpatch
+}:
+let
+  stdenv = gccStdenv; # Darwin is clang by default and it doesn't work for this.
+in
+stdenv.mkDerivation rec {
+  pname = "libpromhttp";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "digitalocean";
+    repo = "prometheus-client-c";
+    rev = "v${version}";
+    sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libmicrohttpd libprom ];
+  doCheck = false;
+
+  patches = [
+     # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
+     # installs headers in /usr/include (absolute)
+    (fetchpatch {
+      url = "https://github.com/digitalocean/prometheus-client-c/commit/5fcedeb506b7d47dd7bab35797f2c3f23db6fe10.patch";
+      sha256 = "10hzg8v5jcgxz224kdq0nha9vs78wz098b0ys7gig2iwgrg018fy";
+    }) 
+    (fetchpatch {
+      url = "https://github.com/digitalocean/prometheus-client-c/commit/0c15e7e45ad0c3726593591fdd7d8f2fde845fe3.patch";
+      sha256 = "06899v1xz3lpsdxww4p3q7pv8nrymnibncdc472056znr5fidlp0";
+    }) 
+  ];
+
+  preConfigure = ''
+    cd promhttp
+  '';
+
+  meta = {
+    homepage = "https://github.com/digitalocean/prometheus-client-c/";
+    description = "A Prometheus HTTP Endpoint in C";
+    platforms = stdenv.lib.platforms.unix;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = [ stdenv.lib.maintainers.cfsmp3 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 188a5091ca44..8e59a4a8009d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13427,6 +13427,8 @@ in
 
   libprom = callPackage ../development/libraries/libprom { };
 
+  libpromhttp = callPackage ../development/libraries/libpromhttp { };
+
   libproxy = callPackage ../development/libraries/libproxy {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation JavaScriptCore;
   };
