From: "Veselin Ivanov" <v3s1ez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gow: init at unstable-2023-02-08
Date: Sat, 25 Mar 2023 23:16:30 +0000
Message-ID: <223154.patch.e992ea63a7f2@nixpkgs.nixlore.dev>
In-Reply-To: <223154@nixpkgs.nixlore.dev>
References: <223154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223154/commits/e992ea63a7f2ced6668fb1a9a21753f51ce0108b
X-GitHub-Login: veselyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gow/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/gow/default.nix

diff --git a/pkgs/development/tools/gow/default.nix b/pkgs/development/tools/gow/default.nix
new file mode 100644
index 000000000000..b61c84c31226
--- /dev/null
+++ b/pkgs/development/tools/gow/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gow";
+  version = "unstable-2023-02-08";
+
+  src = fetchFromGitHub {
+    owner = "mitranim";
+    repo = pname;
+    rev = "36c8536a96b851631e800bb00f73383fc506f210";
+    sha256 = "sha256-q56s97j+Npurb942TeQhJPqq1vl/XFe7a2Dj5fw7EtQ=";
+  };
+
+  vendorSha256 = "sha256-o6KltbjmAN2w9LMeS9oozB0qz9tSMYmdDW3CwUNChzA=";
+
+  tags = [ "mitranim" "gow" "go" "golang" "file" "watch" "watcher" "gowatch" "go-watch" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mitranim/gow";
+    description = "Missing watch mode for Go commands";
+    maintainers = with maintainers; [ v3s1e ];
+    license = licenses.unlicense;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd931ae4aa2f..d20975c67024 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26727,6 +26727,8 @@ with pkgs;
 
   gotools = callPackage ../development/tools/gotools { };
 
+  gow = callPackage ../development/tools/gow { };
+
   gotop = callPackage ../tools/system/gotop {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
