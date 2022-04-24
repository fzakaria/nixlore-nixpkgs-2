From: "cap" <cap@libre.community>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] slithin: init 1.0.13.0
Date: Sun, 24 Apr 2022 15:45:28 +0000
Message-ID: <170105.patch.e5742995b65b@nixpkgs.nixlore.dev>
In-Reply-To: <170105@nixpkgs.nixlore.dev>
References: <170105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170105/commits/e5742995b65b6f10013bcb72495338eb3c10903e
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/remarkable/slithin/default.nix       | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/remarkable/slithin/default.nix

diff --git a/pkgs/applications/misc/remarkable/slithin/default.nix b/pkgs/applications/misc/remarkable/slithin/default.nix
new file mode 100644
index 000000000000..17df26f7e906
--- /dev/null
+++ b/pkgs/applications/misc/remarkable/slithin/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, lib
+, dpkg
+, fetchurl
+, icu
+, remarkable2-toolchain
+, fontconfig
+, vscode-extensions
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation rec {
+    pname = "slithin";
+	version = "1.0.13.0";
+    src = fetchurl {
+      url = "https://github.com/furesoft/Slithin/releases/download/${version}/Slithin.${version}.linux-x64.deb";
+      sha512 = "14g32h3b8vk1qlxm2jvy68w3hbcgbwas027kx0pklcdp407kq54gid0spmn0c2cg9q6bqlbkg6kzfq300pq4lf7qd6b2xmfm9ykg8p0";
+    };
+
+	nativeBuildInputs = [
+	autoPatchelfHook
+	];
+
+	unpackCmd = ''
+    mkdir ./unpack
+    ${dpkg}/bin/dpkg-deb -x $curSrc ./unpack
+	'';
+
+	buildInputs = [
+    stdenv.cc.cc.lib
+	fontconfig.lib
+	vscode-extensions.ms-python.python.out
+  	];
+
+	runtimeDependencies = [
+	icu
+	];
+
+	installPhase = ''
+    mkdir -p $out
+    mv usr $out/usr
+	'';
+
+	meta = {
+    homepage = "https://github.com/furesoft/Slithin/";
+    description = "Slithin is a forever free, cross-platform managenment tool for Remarkable Devices.";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.gpl3;
+  	};
+}
