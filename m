From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clilol: init at 1.0.4
Date: Sun, 02 Jul 2023 00:11:24 +0000
Message-ID: <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
In-Reply-To: <240994@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994/commits/c97ddafbb27936f60dd9648ffe411b36c08144b0
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clilol is command line tool for interacting with omg.lol services.
---
 .../networking/clilol/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/clilol/default.nix

diff --git a/pkgs/applications/networking/clilol/default.nix b/pkgs/applications/networking/clilol/default.nix
new file mode 100644
index 000000000000..000a4d881a52
--- /dev/null
+++ b/pkgs/applications/networking/clilol/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchgit }:
+
+buildGoModule rec {
+  pname = "clilol";
+  version = "1.0.4";
+
+  src = fetchgit {
+    url = "https://git.mcornick.dev/mcornick/clilol.git";
+    rev = "v${version}";
+    hash = "sha256-VlL5prd021JrOf33jUdqORk9MxpyRQHNMpqDoSLLYi8=";
+  };
+
+  vendorHash = "sha256-i4UG52Z1zTM4VHBaNf5IYfQKnpC5iZTkK6L5hyQ6f4s=";
+
+  # attempts to make calls to api.omg.lol
+  doCheck = false;
+
+  ldflags = [
+    "-X git.mcornick.dev/mcornick/clilol/cmd.version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "CLI for omg.lol";
+    homepage = "https://mcornick.dev/clilol/";
+    changelog = "https://git.mcornick.dev/mcornick/clilol/releases/tag/${version}";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.qbit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae6f3be59fef..6648b0a101ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36249,6 +36249,8 @@ with pkgs;
 
   clightning = callPackage ../applications/blockchains/clightning { };
 
+  clilol = callPackage ../applications/networking/clilol { };
+
   besu = callPackage ../applications/blockchains/besu { };
 
   bitcoin-abc  = libsForQt5.callPackage ../applications/blockchains/bitcoin-abc {
