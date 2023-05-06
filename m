From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unxip: init at 2.1
Date: Sat, 06 May 2023 20:08:06 +0000
Message-ID: <230390.patch.3ae79ec57b00@nixpkgs.nixlore.dev>
In-Reply-To: <230390@nixpkgs.nixlore.dev>
References: <230390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230390/commits/3ae79ec57b009f8c40aef4122798959ed0f71e0a
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unxip/default.nix | 35 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/archivers/unxip/default.nix

diff --git a/pkgs/tools/archivers/unxip/default.nix b/pkgs/tools/archivers/unxip/default.nix
new file mode 100644
index 000000000000..3256e8b292b1
--- /dev/null
+++ b/pkgs/tools/archivers/unxip/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, swift
+, swiftpm
+, Compression
+}:
+stdenv.mkDerivation rec {
+  pname = "unxip";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "saagarjha";
+    repo = "unxip";
+    rev = "v${version}";
+    hash = "sha256-dEeHRLKsCJrviFsT+KawIvp3L4SE2gCiwtOQ7I/VTCA=";
+  };
+
+  nativeBuildInputs = [ swift swiftpm ];
+  buildInputs = [ Compression ];
+
+  installPhase = ''
+    binPath="$(swiftpmBinPath)"
+    mkdir -p $out/bin
+    cp $binPath/unxip $out/bin/
+  '';
+
+  meta = {
+    description = "A fast Xcode unarchiver";
+    homepage = "https://github.com/saagarjha/unxip";
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ stephank ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 472449a5b267..84c67618d413 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13989,6 +13989,10 @@ with pkgs;
 
   unshield = callPackage ../tools/archivers/unshield { };
 
+  unxip = swiftPackages.callPackage ../tools/archivers/unxip {
+    inherit (darwin.apple_sdk_11_0.frameworks) Compression;
+  };
+
   unzip = callPackage ../tools/archivers/unzip { };
 
   unzipNLS = lowPrio (unzip.override { enableNLS = true; });
