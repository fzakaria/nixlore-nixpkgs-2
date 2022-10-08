From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] mdio-tool: init at unstable-2019-02-06
Date: Sat, 08 Oct 2022 21:52:09 +0000
Message-ID: <195144.patch.ea6124239b89@nixpkgs.nixlore.dev>
In-Reply-To: <195144@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144/commits/ea6124239b89726b281522ce71dac1948c98acc6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mdio-tool/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/mdio-tool/default.nix

diff --git a/pkgs/os-specific/linux/mdio-tool/default.nix b/pkgs/os-specific/linux/mdio-tool/default.nix
new file mode 100644
index 000000000000..3af98eaae6a9
--- /dev/null
+++ b/pkgs/os-specific/linux/mdio-tool/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation {
+  pname = "mdio-tool";
+  # Will probably never update again
+  version = "unstable-2019-02-06";
+
+  src = fetchFromGitHub {
+    owner = "linien-org";
+    repo = "mdio-tool";
+    rev = "72bd5a915ff046a59ce4303c8de672e77622a86c";
+    sha256 = "sha256-NNLFmYzd1trh/9b90r+OdE/FloNQpMzsTgur49Ep4A0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "A tool to read and write MII registers from ethernet physicals under linux";
+    homepage = "https://github.com/linien-org/mdio-tool";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.doronbehar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20eabe5da29f..3d9923ebebff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2789,6 +2789,8 @@ with pkgs;
 
   lsix = callPackage ../tools/graphics/lsix { };
 
+  mdio-tool = callPackage ../os-specific/linux/mdio-tool { };
+
   mdr = callPackage ../tools/misc/mdr { };
 
   mobilecoin-wallet = callPackage ../applications/misc/mobilecoin-wallet { };
