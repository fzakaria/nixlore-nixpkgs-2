From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomic-swap: init at 0.4.0
Date: Mon, 19 Jun 2023 21:14:08 +0000
Message-ID: <238649.patch.33713df06013@nixpkgs.nixlore.dev>
In-Reply-To: <238649@nixpkgs.nixlore.dev>
References: <238649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238649/commits/33713df06013a5a2209d2d34a0f287cc54c44c8b
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/atomic-swap/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/atomic-swap/default.nix

diff --git a/pkgs/applications/misc/atomic-swap/default.nix b/pkgs/applications/misc/atomic-swap/default.nix
new file mode 100644
index 000000000000..16eff5580e89
--- /dev/null
+++ b/pkgs/applications/misc/atomic-swap/default.nix
@@ -0,0 +1,33 @@
+{ lib, fetchFromGitHub, buildGoModule, makeWrapper, monero-cli }:
+buildGoModule rec {
+  pname = "atomic-swap";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "AthanorLabs";
+    repo = "atomic-swap";
+    rev = "v${version}";
+    hash = "sha256-CYqYRYLMfvPX8TqyFSRg4ookeIfYGc0HDzu/Ip9Ecsg=";
+  };
+
+  vendorHash = "sha256-igHuklt76r7MDxz8TAaFgFdQS7L3DJkMYarAMNVYTC4=";
+
+  subPackages = [ "cmd/swapcli" "cmd/swapd" ];
+  tags = [ "prod" ];
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/swapd --prefix PATH : ${lib.makeBinPath [ monero-cli ]}
+  '';
+
+  meta = with lib; {
+    platforms = with platforms; all;
+    mainProgram = "swapcli";
+    description = "ETH-XMR atomic swap implementation";
+    homepage = "https://github.com/AthanorLabs/atomic-swap";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ lord-valen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 119a086fc789..b20ffa673f60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29441,6 +29441,8 @@ with pkgs;
 
   appvm = callPackage ../applications/virtualization/appvm { };
 
+  atomic-swap = callPackage ../applications/misc/atomic-swap { };
+
   yggdrasil = callPackage ../tools/networking/yggdrasil { };
 
   masterpdfeditor = libsForQt5.callPackage ../applications/misc/masterpdfeditor { };
