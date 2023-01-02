From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] convenient_test_manager: init at 1.2.1
Date: Mon, 02 Jan 2023 16:51:15 +0000
Message-ID: <208778.patch.594dab71e745@nixpkgs.nixlore.dev>
In-Reply-To: <208778@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778/commits/594dab71e74567811553b07f82b269e870e8dea1
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../tools/convenient_test_manager/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/tools/convenient_test_manager/default.nix

diff --git a/pkgs/development/tools/convenient_test_manager/default.nix b/pkgs/development/tools/convenient_test_manager/default.nix
new file mode 100644
index 000000000000..dfea5d698615
--- /dev/null
+++ b/pkgs/development/tools/convenient_test_manager/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, flutter
+, makeDesktopItem
+, libvlc
+, copyDesktopItems
+}:
+
+flutter.mkFlutterApp rec {
+  pname = "convenient-test-manager";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "fzyzcjy";
+    repo = "flutter_convenient_test";
+    rev = "v${version}";
+    sha256 = "sha256-f0+nATpBAd+3ELRq7dfKi9HCawgF3LAAs0UqYjnKCPw=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = "${placeholder "out"}/bin/convenient_test_manager";
+    icon = "convenient_test_manager";
+    desktopName = "Convenient Test Manager";
+    genericName = "Flutter test runner";
+    categories = [ "Development" ];
+  };
+
+  vendorHash = "sha256-0VZizwFlUfvrXLMn5iya2UMLcHhn5GtKaj2zekhqPS0=";
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  buildInputs = [ libvlc ];
+
+  sourceRoot = "source/packages/convenient_test_manager";
+  meta = with lib; {
+    description = "Companion app to the widely used Flutter convenient_test framework";
+    homepage = "https://github.com/fzyzcjy/flutter_convenient_test";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ gilice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1623a08256a3..8de37f89d0be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15509,6 +15509,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  convenient_test_manager = callPackage ../development/tools/convenient_test_manager {};
+
   devserver = callPackage ../development/tools/rust/devserver {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
     openssl = openssl_1_1;
