From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: init at 0.8.6
Date: Sun, 07 Aug 2022 20:46:44 +0000
Message-ID: <185596.patch.026e049f69a3@nixpkgs.nixlore.dev>
In-Reply-To: <185596@nixpkgs.nixlore.dev>
References: <185596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185596/commits/026e049f69a39cb7d433dc53af8216a4d336a8a5
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netbird/default.nix | 58 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/networking/netbird/default.nix

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
new file mode 100644
index 000000000000..8371a8992da3
--- /dev/null
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, xorg
+, gtk3
+, libayatana-appindicator-gtk3
+}:
+buildGoModule rec {
+  pname = "netbird";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    owner = "netbirdio";
+    repo = "netbird";
+    rev = "v${version}";
+    sha256 = "sha256-O/RfaDHiyzY3h4ubIFRgb6Tgge+bnZSfUb3X0wKGAnA";
+  };
+
+  buildInputs = [
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXxf86vm
+    xorg.libXinerama
+    gtk3
+    libayatana-appindicator-gtk3
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  vendorSha256 = "sha256-KtRQwrCBsOX7Jk9mKdDNOD7zfssADfBXCO1RPZbp5Aw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/netbirdio/netbird/client/system.version=${version}"
+    "-X main.commit=${src.rev}"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/client $out/bin/netbird
+    mv $out/bin/management $out/bin/netbird-mgmt
+    mv $out/bin/migration $out/bin/netbird-migration
+    mv $out/bin/signal $out/bin/netbird-signal
+    mv $out/bin/ui $out/bin/netbird-ui
+  '';
+
+  meta = with lib; {
+    description = "Connect your devices into a single secure private WireGuard®-based mesh network";
+    homepage = "https://netbird.io/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b3a99113651..1c2e56bac9a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24077,6 +24077,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Security;
   };
 
+  netbird = callPackage ../tools/networking/netbird { };
+
   nettools = if stdenv.isLinux
     then callPackage ../os-specific/linux/net-tools { }
     else unixtools.nettools;
