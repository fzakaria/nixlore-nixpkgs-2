From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packetcrytp: init at 0.4.4
Date: Sat, 23 Oct 2021 11:55:54 +0000
Message-ID: <142653.patch.8dcb3ba96595@nixpkgs.nixlore.dev>
In-Reply-To: <142653@nixpkgs.nixlore.dev>
References: <142653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142653/commits/8dcb3ba96595842c7e68c6dfcbe0f98a0ccf77cb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/packetcrypt/default.nix       | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/blockchains/packetcrypt/default.nix

diff --git a/pkgs/applications/blockchains/packetcrypt/default.nix b/pkgs/applications/blockchains/packetcrypt/default.nix
new file mode 100644
index 000000000000..70ad10d2c52c
--- /dev/null
+++ b/pkgs/applications/blockchains/packetcrypt/default.nix
@@ -0,0 +1,21 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "packetcrypt";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "cjdelisle";
+    repo = "${pname}_rs";
+    rev = "${pname}-v${version}";
+    hash = "sha256-mfFqha8Z+xC6FW5w9z+EC1f9ZvV6XADUW7XOU1i1p+8=";
+  };
+
+  cargoSha256 = "sha256-gLgh5rgEL480EGnn6lsfsfeHKm23LugZcuT26kNv1ss=";
+
+  meta = with lib; src.meta // {
+    description = "PacketCrypt miner implementation in Rust";
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1680647d4b7b..5c61d4e57ca9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29441,6 +29441,7 @@ with pkgs;
 
   nbxplorer = callPackage ../applications/blockchains/nbxplorer { };
 
+  packetcrypt = callPackage ../applications/blockchains/packetcrypt { };
   pktd = callPackage ../applications/blockchains/pktd { };
 
   pivx = libsForQt5.callPackage ../applications/blockchains/pivx { withGui = true; };
