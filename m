From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] qt6.qtshadertools: init 6.2.0
Date: Sat, 16 Oct 2021 14:45:15 +0000
Message-ID: <141883.patch.bd8a100ceda4@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/bd8a100ceda4159e125fbc0a96a24cbb523cce9d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtshadertools.nix      | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtshadertools.nix

diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
new file mode 100644
index 000000000000..4543ae8b6819
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -0,0 +1,15 @@
+{ qtModule
+, qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+}:
+
+qtModule {
+  pname = "qtshadertools";
+  qtInputs = [ qtbase ];
+  buildInputs = [ libglvnd libxkbcommon vulkan-headers ];
+  outputs = [ "out" "dev" ];
+  # quickfix so cmake can find bin/qsb
+  postFixup = ''
+    ln -v -s $out/bin $dev/
+  '';
+}
