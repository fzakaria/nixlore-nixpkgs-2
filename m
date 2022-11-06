From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zstr: init at 1.0.6
Date: Sun, 06 Nov 2022 18:24:58 +0000
Message-ID: <199879.patch.debcbe535c08@nixpkgs.nixlore.dev>
In-Reply-To: <199879@nixpkgs.nixlore.dev>
References: <199879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199879/commits/debcbe535c086baa908f11eb3fb37995fa0785a2
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zstr/default.nix | 26 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/zstr/default.nix

diff --git a/pkgs/development/libraries/zstr/default.nix b/pkgs/development/libraries/zstr/default.nix
new file mode 100644
index 000000000000..44be87bb36d3
--- /dev/null
+++ b/pkgs/development/libraries/zstr/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "zstr";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "mateidavid";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-2GykW2IH8o7v2xAa2IIPuTEMS6WK6Edg+sw4xC/fV/U=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib/zstr/
+    cp CMakeLists.txt $out/lib/zstr/zstrConfig.cmake
+    cp -r src $out/include
+  '';
+
+  meta = with lib; {
+    description = "A C++ header-only ZLib wrapper";
+    homepage = "https://github.com/mateidavid/zstr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marius851000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60ef2c4d3f86..aa79c4cddc13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23044,6 +23044,8 @@ with pkgs;
 
   zita-resampler = callPackage ../development/libraries/audio/zita-resampler { };
 
+  zstr = callPackage ../development/libraries/zstr { };
+
   zz = callPackage ../development/compilers/zz { };
 
   zziplib = callPackage ../development/libraries/zziplib { };
