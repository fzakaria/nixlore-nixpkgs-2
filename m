From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-search: init at 0.6.7
Date: Mon, 27 Mar 2023 18:34:41 +0000
Message-ID: <223422.patch.fc95f73b891b@nixpkgs.nixlore.dev>
In-Reply-To: <223422@nixpkgs.nixlore.dev>
References: <223422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223422/commits/fc95f73b891b193d20dfaa8f8ddfcb8b6ef5aae3
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s-search: init at 0.6.7

s-search: init at 0.6.7
---
 pkgs/tools/misc/s-search/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/s-search/default.nix

diff --git a/pkgs/tools/misc/s-search/default.nix b/pkgs/tools/misc/s-search/default.nix
new file mode 100644
index 000000000000..f4a90a69c435
--- /dev/null
+++ b/pkgs/tools/misc/s-search/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "s-search";
+  version = "0.6.7";
+
+  src = fetchFromGitHub {
+    owner = "zquestz";
+    repo = "s";
+    rev = "v${version}";
+    hash = "sha256-VyNxRMStZgmRIwIsfIrp5NhpC+81lkCvfi3RnzgUpnc=";
+  };
+
+  vendorHash = "sha256-tyXxnmsl1+XiLGsQrA9dwwnOCc4WQsJakZvIaWyLgEM=";
+
+  ldflags = [ "-s" "-w" ];
+
+
+  meta = with lib; {
+    description = "Open a web search in your terminal";
+    homepage = "https://github.com/zquestz/s";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fedx-sudo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b91200290aaf..37da02acc9f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -280,6 +280,8 @@ with pkgs;
 
   fishnet = callPackage ../servers/fishnet { };
 
+  s-search = callPackage ../tools/misc/s-search { };
+
   fission = callPackage ../development/tools/fission { };
 
   apko = callPackage ../development/tools/apko { };
