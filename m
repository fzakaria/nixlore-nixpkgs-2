From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pihole-ftl: init at 5.8.1
Date: Thu, 31 Dec 2020 16:02:59 +0000
Message-ID: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
In-Reply-To: <108055@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055/commits/239c301752b1168b18e2ea7486ca8ee9e6ad6247
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pihole-ftl/default.nix | 59 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/networking/pihole-ftl/default.nix

diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
new file mode 100644
index 000000000000..0bf14e58ad25
--- /dev/null
+++ b/pkgs/tools/networking/pihole-ftl/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, cmake
+, fetchFromGitHub
+, gmp
+, libidn
+, nettle
+, readline
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pihole-ftl";
+  version = "5.8.1";
+
+  src = fetchFromGitHub {
+    owner = "pi-hole";
+    repo = "FTL";
+    rev = "v${version}";
+    sha512 = "1ybf71jwr781c7q3xvjla2vhnarba6dpp94ghzd31vhdc038g36f0ad2xp3hh8bk1hmlwzzqpcd5pl23w0f4b19kgms4cbk8rh6nvpr";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ gmp libidn nettle readline ];
+
+  CFLAGS = [
+    # Upstream converts from enum to const enum
+    "-Wno-error=enum-conversion"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX" \
+
+    substituteInPlace src/version.h.in \
+      --replace "@GIT_VERSION@" "v${version}" \
+      --replace "@GIT_DATE@" "1970-01-01" \
+      --replace "@GIT_BRANCH@" "master" \
+      --replace "@GIT_TAG@" "v${version}" \
+      --replace "@GIT_HASH@" "builtfromreleasetarball"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp pihole-FTL $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Pi-hole FTL engine";
+    homepage = "https://github.com/pi-hole/FTL";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ jamiemagee ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de4ca34dd0c7..91ab81eee48f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2990,6 +2990,8 @@ in
 
   piglit = callPackage ../tools/graphics/piglit { };
 
+  pihole-ftl = callPackage ../tools/networking/pihole-ftl { };
+
   playerctl = callPackage ../tools/audio/playerctl { };
 
   poweralertd = callPackage ../tools/misc/poweralertd { };
