From: "rowanG077" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powercap: init at c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4
Date: Sun, 01 Aug 2021 17:13:49 +0000
Message-ID: <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
In-Reply-To: <132337@nixpkgs.nixlore.dev>
References: <132337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132337/commits/3b9f05220bd6ad11940a1c06f75ba4a05ae1b705
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/i8kutils/default.nix | 34 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/os-specific/linux/i8kutils/default.nix

diff --git a/pkgs/os-specific/linux/i8kutils/default.nix b/pkgs/os-specific/linux/i8kutils/default.nix
new file mode 100644
index 000000000000..7a92697e04ae
--- /dev/null
+++ b/pkgs/os-specific/linux/i8kutils/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, tcl }:
+
+stdenv.mkDerivation rec {
+  pname = "i8kutils";
+  version = "c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4";
+
+  src = fetchFromGitHub {
+    owner = "vitorafsr";
+    repo = "i8kutils";
+    rev = version;
+    sha256 = "0dlfv5chc7izqg0rbllw32i3my3sv229mrz1qgwxc01ghbip00y8";
+  };
+
+  buildInputs = [ tcl ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp i8kctl $out/bin/i8kctl
+    sed "s|I8KCTL=/usr/bin/i8kctl|I8KCTL=$out/bin/i8kctl|g" i8kfan > $out/bin/i8kfan
+    sed "s|i8kfan       /usr/bin/i8kfan|i8kfan       $out/bin/i8kfan|g" i8kmon > $out/bin/i8kmon
+    chmod +rx $out/bin/i8kfan $out/bin/i8kmon
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tools to control and monitor fans on some Dell laptops";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ rowanG077 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63c64bb3e3bd..8f3812069e60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20817,6 +20817,8 @@ in
 
   pcm = callPackage ../os-specific/linux/pcm { };
 
+  i8kutils = callPackage ../os-specific/linux/i8kutils { };
+
   ifmetric = callPackage ../os-specific/linux/ifmetric {};
 
   ima-evm-utils = callPackage ../os-specific/linux/ima-evm-utils {
