From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taproot-assets: 0.1.0-alpha -> 0.2.2
Date: Tue, 04 Jul 2023 02:23:58 +0000
Message-ID: <241387.patch.d46a37cbb6b5@nixpkgs.nixlore.dev>
In-Reply-To: <241387@nixpkgs.nixlore.dev>
References: <241387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241387/commits/d46a37cbb6b5c9cc7327a117db57743b7466ea59
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/taproot-assets/default.nix    | 29 +++++++++++++++++++
 .../applications/blockchains/taro/default.nix | 29 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/blockchains/taproot-assets/default.nix
 delete mode 100644 pkgs/applications/blockchains/taro/default.nix

diff --git a/pkgs/applications/blockchains/taproot-assets/default.nix b/pkgs/applications/blockchains/taproot-assets/default.nix
new file mode 100644
index 000000000000..80cc3dbfebbe
--- /dev/null
+++ b/pkgs/applications/blockchains/taproot-assets/default.nix
@@ -0,0 +1,29 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "taproot-assets";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "lightninglabs";
+    repo = "taproot-assets";
+    rev = "v${version}";
+    hash = "sha256-DOtCnPnS5Oq5B4xaYmNCXxMYJ9fhPZ11OfPKXH7eKUg=";
+  };
+
+  vendorHash = "sha256-fc++0M7Mnn1nJOkV2gzAVRQCp3vOqsO2OQNlOKaMmB4=";
+
+  subPackages = [ "cmd/tapcli" "cmd/tapd" ];
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Daemon for the Taro protocol specification";
+    homepage = "https://github.com/lightninglabs/taro";
+    license = licenses.mit;
+    maintainers = with maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/applications/blockchains/taro/default.nix b/pkgs/applications/blockchains/taro/default.nix
deleted file mode 100644
index ef2c71ebd6fa..000000000000
--- a/pkgs/applications/blockchains/taro/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-}:
-
-buildGoModule rec {
-  pname = "taro";
-  version = "0.1.0-alpha";
-
-  src = fetchFromGitHub {
-    owner = "lightninglabs";
-    repo = "taro";
-    rev = "v${version}";
-    sha256 = "sha256-0kEdGHi+R9Ns3cVgHSpK/GMVqi8xU/xV831ogV2ErYM=";
-  };
-
-  vendorSha256 = "sha256-huQZy62lx82lmuCQ7RQ+7SLMJIBYKfXbw+2ZkswPXxw=";
-
-  subPackages = [ "cmd/tarocli" "cmd/tarod" ];
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = "Daemon for the Taro protocol specification";
-    homepage = "https://github.com/lightninglabs/taro";
-    license = licenses.mit;
-    maintainers = with maintainers; [ prusnak ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e12893e27e0..82a57ab7e893 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1648,6 +1648,7 @@ mapAliases ({
   tangogps = foxtrotgps; # Added 2020-01-26
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
+  taro = taproot-assets; # Added 2023-07-04
   tdesktop = telegram-desktop; # Added 2023-04-07
   tdm = throw "tdm has been removed because nobody can figure out how to fix OpenAL integration. Use precompiled binary and `steam-run` instead";
   teleconsole = throw "teleconsole is archived by upstream"; # Added 2022-04-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd22a2c7655c..41ee53778add 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36464,7 +36464,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  taro = callPackage ../applications/blockchains/taro { };
+  taproot-assets = callPackage ../applications/blockchains/taproot-assets { };
 
   inherit (callPackages ../applications/blockchains/teos { })
     teos
