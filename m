From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] font-roboto
Date: Sat, 14 Oct 2023 00:13:36 +0000
Message-ID: <260968.patch.ca4beb7bd9e9@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/ca4beb7bd9e9a617a12c32d9ce9733916536704d
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/font-roboto/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/font-roboto/default.nix

diff --git a/pkgs/development/python-modules/font-roboto/default.nix b/pkgs/development/python-modules/font-roboto/default.nix
new file mode 100644
index 000000000000..dbd09c0f9425
--- /dev/null
+++ b/pkgs/development/python-modules/font-roboto/default.nix
@@ -0,0 +1,19 @@
+{ buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "font-roboto";
+  version = "0.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-i8kTa/RmCfuxOvR4MBZ5mxTiPdopSmF5EXHefqLsRX8=";
+  };
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "Roboto is a neo-grotesque sans-serif font family designed by Google for the Android mobile OS.";
+    homepage = "https://github.com/pimoroni/fonts-python";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3de1a26b9f38..051dfb1d94d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4159,6 +4159,8 @@ self: super: with self; {
 
   folium = callPackage ../development/python-modules/folium { };
 
+  font-roboto = callPackage ../development/python-modules/font-roboto { };
+
   fontawesomefree = callPackage ../development/python-modules/fontawesomefree { };
 
   fontforge = toPythonModule (pkgs.fontforge.override {
