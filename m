From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpcmd: Init package
Date: Sat, 19 Feb 2022 06:47:34 +0000
Message-ID: <160847.patch.08394f5666ff@nixpkgs.nixlore.dev>
In-Reply-To: <160847@nixpkgs.nixlore.dev>
References: <160847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160847/commits/08394f5666ff47aa0b4972fb5c4cb079a60b13bb
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/dpcmd/default.nix | 38 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/misc/dpcmd/default.nix

diff --git a/pkgs/tools/misc/dpcmd/default.nix b/pkgs/tools/misc/dpcmd/default.nix
new file mode 100644
index 000000000000..1e8da404df91
--- /dev/null
+++ b/pkgs/tools/misc/dpcmd/default.nix
@@ -0,0 +1,38 @@
+{ fetchFromGitHub
+, lib
+, libusb1
+, pkg-config
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dpcmd";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    rev = "f5646a6fa966f2c2d0e3d7b2d234454fb9d4229a";
+    owner = "DediProgSW";
+    repo = "SF100Linux";
+    sha256 = "0ljqqlzxsp74aci3h0ll59pifjkqskl4vp2898k79b6knb13xhil";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libusb1 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ./dpcmd $out/bin/dpcmd
+    install -Dm644 ChipInfoDb.dedicfg $out/share/DediProg/ChipInfoDb.dedicfg
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/DediProgSW/SF100Linux";
+    description = "Linux software for SF100/SF600";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ felixsinger ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78b867c2c21f..288a89d75cb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5403,6 +5403,8 @@ with pkgs;
 
   flamerobin = callPackage ../applications/misc/flamerobin { };
 
+  dpcmd = callPackage ../tools/misc/dpcmd { };
+
   flashrom = callPackage ../tools/misc/flashrom { };
 
   flent = python3Packages.callPackage ../applications/networking/flent { };
