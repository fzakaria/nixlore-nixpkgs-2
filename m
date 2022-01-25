From: "Darren Gibson" <zarthross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] system76-oled: init at 0.1.4
Date: Tue, 25 Jan 2022 00:37:00 +0000
Message-ID: <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
In-Reply-To: <156637@nixpkgs.nixlore.dev>
References: <156637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156637/commits/2a48bde317abad4cd940632577c1a91621d2e1e7
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/system76-oled/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/linux/system76-oled/default.nix

diff --git a/pkgs/os-specific/linux/system76-oled/default.nix b/pkgs/os-specific/linux/system76-oled/default.nix
new file mode 100644
index 000000000000..8a4ab84d2a17
--- /dev/null
+++ b/pkgs/os-specific/linux/system76-oled/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, dbus
+, libX11
+, libXrandr
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "system76-oled";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256:0xy6fpr9k5wnq074flsxm1k27svvk4pvqyryhdsw1jpch46lzm1f";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ dbus libX11 libXrandr ];
+
+  cargoSha256 = "sha256:13nhs17gzya1by5b301hl8q0pm9m9k1pnzmmgx1v1qam0zd7qj91";
+
+  postInstall = ''
+    install -D -m -0644 data/system76-oled.desktop $out/etc/xdg/autostart/system76-oled.desktop
+  '';
+
+  meta = with lib; {
+    description = "Brightness control for System76 laptops with OLED displays";
+    homepage = "https://github.com/pop-os/system76-oled";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ zarthross ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "system76-oled";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac4c0c528c3..935c3f8e1d03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22683,6 +22683,7 @@ with pkgs;
   nvmet-cli = callPackage ../os-specific/linux/nvmet-cli { };
 
   system76-firmware = callPackage ../os-specific/linux/firmware/system76-firmware { };
+  system76-oled = callPackage ../os-specific/linux/system76-oled {};
 
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
