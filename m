From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/46] flor: init at 1.1.3
Date: Mon, 15 May 2023 13:31:00 +0000
Message-ID: <232046.patch.a10de58b4e5c@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/a10de58b4e5c3ce86fe67b093d31e0f2925b68d6
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flor/default.nix           | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/flor/default.nix

diff --git a/pkgs/development/python-modules/flor/default.nix b/pkgs/development/python-modules/flor/default.nix
new file mode 100644
index 000000000000..1e9b3f2bf8e0
--- /dev/null
+++ b/pkgs/development/python-modules/flor/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "Flor";
+
+  version = "1.1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-H6wQHhYURtuy7lN51blQuwFf5tkFaDhaVJtTjKEv6UI=";
+  };
+
+  meta = with lib; {
+    description = "An efficient Bloom filter implementation in Python";
+    downloadPage = "https://github.com/DCSO/flor/releases";
+    homepage = "https://github.com/DCSO/flor";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2250b002350..d8bf3b8ef046 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3717,6 +3717,8 @@ self: super: with self; {
 
   flit-scm = callPackage ../development/python-modules/flit-scm { };
 
+  flor = callPackage ../development/python-modules/flor { };
+
   flow-record = callPackage ../development/python-modules/flow-record { };
 
   flower = callPackage ../development/python-modules/flower { };
