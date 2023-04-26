From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termbook: init at 1.4.6
Date: Wed, 26 Apr 2023 13:08:20 +0000
Message-ID: <228322.patch.c61da7d20c55@nixpkgs.nixlore.dev>
In-Reply-To: <228322@nixpkgs.nixlore.dev>
References: <228322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228322/commits/c61da7d20c55e567185dbd80f49c09125230b8a0
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/termbook/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/text/termbook/default.nix

diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
new file mode 100644
index 000000000000..5774780bf94e
--- /dev/null
+++ b/pkgs/tools/text/termbook/default.nix
@@ -0,0 +1,22 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "termbook";
+  version = "1.4.6";
+
+  src = fetchFromGitHub {
+    owner = "Byron";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Bo3DI0cMXIfP7ZVr8MAW/Tmv+4mEJBIQyLvRfVBDG8c=";
+  };
+
+  cargoSha256 = "sha256-+LQriLzLYt+mG2qoQeD9/Ay51TKMZpklLH72qrcSV0U=";
+
+  meta = with lib; {
+    description = "A runner for `mdbooks` to keep your documentation tested.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ phaer ];
+    homepage = "https://github.com/Byron/termbook/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e4ab3b30a7b..ded9c704d8fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13544,6 +13544,8 @@ with pkgs;
 
   xteve = callPackage ../servers/xteve { };
 
+  termbook = callPackage ../tools/text/termbook { };
+
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
 
   testdisk-qt = testdisk.override { enableQt = true; };
