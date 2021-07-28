From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corestats: init at 4.2.0
Date: Wed, 28 Jul 2021 06:09:30 +0000
Message-ID: <131777.patch.6fd45bfea0cb@nixpkgs.nixlore.dev>
In-Reply-To: <131777@nixpkgs.nixlore.dev>
References: <131777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131777/commits/6fd45bfea0cb7a2473f31a0c5af8139f8e7179a5
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/corestats/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/system/corestats/default.nix

diff --git a/pkgs/tools/system/corestats/default.nix b/pkgs/tools/system/corestats/default.nix
new file mode 100644
index 000000000000..dc4f6f8f91bb
--- /dev/null
+++ b/pkgs/tools/system/corestats/default.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, libcsys, lm_sensors, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corestats";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-/WBetvbd8e4v+j6e2xbGtSLwNMdLlaahSIks6r889B4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libcsys
+    lm_sensors
+  ];
+
+  meta = with lib; {
+    description = "A system resource viewer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corestats";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab47db86f9e..6fbe24358617 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3914,6 +3914,8 @@ in
 
   corehunt = libsForQt5.callPackage ../applications/misc/corehunt { };
 
+  corestats = libsForQt5.callPackage ../tools/system/corestats { };
+
   certstrap = callPackage ../tools/security/certstrap { };
 
   cfssl = callPackage ../tools/security/cfssl { };
