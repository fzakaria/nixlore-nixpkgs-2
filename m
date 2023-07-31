From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sn-cli: init at 0.2.4
Date: Mon, 31 Jul 2023 06:44:42 +0000
Message-ID: <246312.patch.9dc80d6a32b9@nixpkgs.nixlore.dev>
In-Reply-To: <246312@nixpkgs.nixlore.dev>
References: <246312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246312/commits/9dc80d6a32b9c9504d716816ef744cf7be59cf92
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sn-cli/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/sn-cli/default.nix

diff --git a/pkgs/applications/misc/sn-cli/default.nix b/pkgs/applications/misc/sn-cli/default.nix
new file mode 100644
index 000000000000..b373079c11c8
--- /dev/null
+++ b/pkgs/applications/misc/sn-cli/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, buildGoModule, installShellFiles, stdenv, testers, gh }:
+
+buildGoModule rec {
+  pname = "sn-cli";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "jonhadfield";
+    repo = "sn-cli";
+    rev = "${version}";
+    hash = "sha256-KU1EW/yJ+Ff8Cwv1GnFlRv7AyRLZ4/3tqNUQDJL/peo=";
+  };
+
+  vendorHash = "sha256-mTgh11XjsAedFXJVAP7iaDt1XaGaNYPaozlsN4DNtek=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # requires a server instance to work against
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A command line interface for standard notes";
+    homepage = "https://github.com/jonhadfield/sn-cli";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ s1341 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 877a88a0ff10..2a53e23fb0b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6151,6 +6151,8 @@ with pkgs;
 
   smokeqt = callPackage ../development/libraries/smokeqt { };
 
+  sn-cli = callPackage ../applications/misc/sn-cli { };
+
   snazy = callPackage ../development/tools/snazy { };
 
   snippetpixie = callPackage ../tools/text/snippetpixie { };
