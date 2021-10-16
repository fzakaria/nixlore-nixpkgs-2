From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] openvg-headers: init 1.1 (TODO remove)
Date: Sat, 16 Oct 2021 14:44:47 +0000
Message-ID: <141883.patch.df50b4b85c0d@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/df50b4b85c0d0fd894131054b277808413d7f3fa
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openvg-headers/default.nix      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/openvg-headers/default.nix

diff --git a/pkgs/development/libraries/openvg-headers/default.nix b/pkgs/development/libraries/openvg-headers/default.nix
new file mode 100644
index 000000000000..604e332841f7
--- /dev/null
+++ b/pkgs/development/libraries/openvg-headers/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "openvg-headers";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "OpenVG-Registry";
+    rev = "7a3bd5f4ae8243db01ff6ba703bc84d0ac2c1dc3";
+    sha256 = "5GTrTvQshyRB0w0sEuKDJjiDnWHswudNMb4XPGBVS6E=";
+  };
+
+  buildPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/include/VG
+    cp ${src}/api/1.1/* $out/include/VG
+  '';
+
+  meta = with lib; {
+    description = "OpenVG Header files and API registry";
+    homepage    = "https://www.khronos.org/registry/OpenVG/";
+    platforms   = platforms.linux;
+    license     = licenses.asl20; # assume same license as vulkan-headers
+    #maintainers = [ maintainers.ralith ];
+  };
+}
