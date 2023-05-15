From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/46] libolecf-python: init at 20221024
Date: Mon, 15 May 2023 13:31:20 +0000
Message-ID: <232046.patch.4db40ca58447@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/4db40ca5844791e437cf085972218d9b11e70ba8
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libolecf-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libolecf-python/default.nix

diff --git a/pkgs/development/python-modules/libolecf-python/default.nix b/pkgs/development/python-modules/libolecf-python/default.nix
new file mode 100644
index 000000000000..fa24141082b2
--- /dev/null
+++ b/pkgs/development/python-modules/libolecf-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libolecf-python";
+
+  version = "20221024";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Wtj5f5NRxzc4x49Gh6gqIJ4UZvcEPuGp6NiAqry23qQ=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libolecf";
+    downloadPage = "https://github.com/libyal/libolecf/releases";
+    homepage = "https://github.com/libyal/libolecf/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2244290015c6..0843b8f799db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5702,6 +5702,8 @@ self: super: with self; {
 
   libmsiecf-python = callPackage ../development/python-modules/libmsiecf-python { };
 
+  libolecf-python = callPackage ../development/python-modules/libolecf-python { };
+
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
