From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tinycompress: init at 1.2.8
Date: Thu, 09 Mar 2023 12:58:48 +0000
Message-ID: <220332.patch.ef6952158cb5@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332/commits/ef6952158cb5b31d1505f217d9fa0f55e4999120
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be used by Pipewire later.
---
 .../libraries/tinycompress/default.nix        | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/tinycompress/default.nix

diff --git a/pkgs/development/libraries/tinycompress/default.nix b/pkgs/development/libraries/tinycompress/default.nix
new file mode 100644
index 000000000000..96b82bc696fc
--- /dev/null
+++ b/pkgs/development/libraries/tinycompress/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tinycompress";
+  version = "1.2.8";
+
+  src = fetchurl {
+    url = "mirror://alsa/tinycompress/${pname}-${version}.tar.bz2";
+    hash = "sha256-L4l+URLNO8pnkLXOz9puBmLIvF7g+6uXKyR6DMYg1mw=";
+  };
+
+  meta = with lib; {
+    homepage = "http://www.alsa-project.org/";
+    description = "a userspace library for anyone who wants to use the ALSA compressed APIs";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ k900 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53f98f0a1ce6..9687396f1154 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12747,6 +12747,8 @@ with pkgs;
 
   tinycbor = callPackage ../development/libraries/tinycbor { };
 
+  tinycompress = callPackage ../development/libraries/tinycompress { };
+
   tinyfecvpn = callPackage ../tools/networking/tinyfecvpn { };
 
   tinygltf = callPackage ../development/libraries/tinygltf { };
