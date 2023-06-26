From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 12:13:47 +0000
Message-ID: <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
In-Reply-To: <239916@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916/commits/d0709aa45ff890cfeec2bcb0a5cf49c2bfa0ef80
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/transfer-sh/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/servers/transfer-sh/default.nix

diff --git a/pkgs/servers/transfer-sh/default.nix b/pkgs/servers/transfer-sh/default.nix
new file mode 100644
index 000000000000..55444e63a3cc
--- /dev/null
+++ b/pkgs/servers/transfer-sh/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "transfer-sh";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "dutchcoders";
+    repo = "transfer.sh";
+    rev = "v${version}";
+    hash = "sha256-87BqRJjjyXHejYbmJiG6nEPmThT1h1jW3XWq3FlzE5I=";
+  };
+
+  vendorHash = "sha256-CpEdWhvvQhvTWra7xQnXgJWKDnaod6NHkGiz4hoTy4g=";
+
+  meta = with lib; {
+    description = "Easy and fast file sharing and pastebin server with access from the command-line";
+    homepage = "https://github.com/dutchcoders/transfer.sh";
+    changelog = "https://github.com/dutchcoders/transfer.sh/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pinpox ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff6ad9ee1159..a704549709c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13321,6 +13321,8 @@ with pkgs;
 
   tran = callPackage ../tools/networking/tran { };
 
+  transfer-sh = callPackage ../servers/transfer-sh { };
+
   trayscale = callPackage ../applications/networking/trayscale { };
 
   tpmmanager = libsForQt5.callPackage ../applications/misc/tpmmanager { };
