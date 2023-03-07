From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcap-cli: init at v0.0.31
Date: Tue, 07 Mar 2023 21:32:09 +0000
Message-ID: <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
In-Reply-To: <220057@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057/commits/e684920f0d591fda462035182e71ae9293c5b94a
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/mcap/mcap-cli/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/mcap/mcap-cli/default.nix

diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
new file mode 100644
index 000000000000..223091d24d89
--- /dev/null
+++ b/pkgs/development/tools/mcap/mcap-cli/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchgit
+}:
+
+buildGoModule rec {
+  pname = "mcap-cli";
+  version = "0.0.31";
+
+  src = fetchgit {
+    url = "https://github.com/foxglove/mcap";
+    rev = "releases/mcap-cli/v${version}";
+    sha256 = "sha256-SmI2MSKf4j6u+MnO1WH4s8i9H9kpUkjIhhrwk/qht2s=";
+    fetchLFS = true;
+  };
+
+  sourceRoot = "mcap/go/cli/mcap";
+
+  proxyVendor = true;
+  vendorHash = "sha256-3TSwOgTIaBg5U8UdQ74LmsS8gS05Yw02JjfaIN9fKQQ=";
+
+  meta = with lib; {
+    description = "MCAP CLI tool to inspect and fix MCAP files";
+    homepage = "https://github.com/foxglove/mcap";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ therishidesai ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ca086ee4998..e46d88c39cbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5199,6 +5199,8 @@ with pkgs;
 
   maxcso = callPackage ../tools/archivers/maxcso {};
 
+  mcap-cli = callPackage ../development/tools/mcap/mcap-cli {};
+
   medusa = callPackage ../tools/security/medusa { };
 
   megasync = libsForQt5.callPackage ../applications/misc/megasync {
