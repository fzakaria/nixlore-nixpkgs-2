From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oneVPL-intel-gpu: init at 23.2.4
Date: Sat, 08 Jul 2023 22:52:42 +0000
Message-ID: <242359.patch.24ea809b7be4@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359/commits/24ea809b7be40341a479b01a6e1aa9dac50749d5
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/oneVPL-intel-gpu/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/oneVPL-intel-gpu/default.nix

diff --git a/pkgs/development/libraries/oneVPL-intel-gpu/default.nix b/pkgs/development/libraries/oneVPL-intel-gpu/default.nix
new file mode 100644
index 000000000000..88b604733840
--- /dev/null
+++ b/pkgs/development/libraries/oneVPL-intel-gpu/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libdrm
+, libva
+}:
+
+stdenv.mkDerivation rec {
+  pname = "onevpl-intel-gpu";
+  version = "23.2.4";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "oneVPL-intel-gpu";
+    rev = "intel-onevpl-${version}";
+    sha256 = "sha256-v6SMAFI2bYmn0jz5Tb9fjg+/KXpaEXqur+2FoCa7pAk=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ libdrm libva ];
+
+  meta = {
+    description = "oneAPI Video Processing Library Intel GPU implementation";
+    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
+    changelog = "";
+    license = [ lib.licenses.mit ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.evanrichter ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66e3a71f99c..90dfd857bab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24302,6 +24302,8 @@ with pkgs;
 
   oneVPL = callPackage ../development/libraries/oneVPL { };
 
+  oneVPL-intel-gpu = callPackage ../development/libraries/oneVPL-intel-gpu { };
+
   oniguruma = callPackage ../development/libraries/oniguruma { };
 
   oobicpl = callPackage ../development/libraries/science/biology/oobicpl { };
