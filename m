From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ulid: init at 1.1.0
Date: Tue, 08 Aug 2023 10:02:49 +0000
Message-ID: <247911.patch.9d59419088f5@nixpkgs.nixlore.dev>
In-Reply-To: <247911@nixpkgs.nixlore.dev>
References: <247911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247911/commits/9d59419088f5bb65ddc498a5a228b9f13dffea70
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ulid/default.nix           | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/ulid/default.nix

diff --git a/pkgs/development/python-modules/ulid/default.nix b/pkgs/development/python-modules/ulid/default.nix
new file mode 100644
index 000000000000..ebf35db665f9
--- /dev/null
+++ b/pkgs/development/python-modules/ulid/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "ulid";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ulid-py";
+    sha256 = "sha256-3GiEvpFVjfB3wwEbn7DIfRCXy4/GU0sR8xAWGv1XOPA=";
+  };
+
+  meta = with lib; {
+    description = "Universally Unique Lexicographically Sortable Identifier (ULID) in Python";
+    homepage = "https://github.com/ahawker/ulid";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4bb7f8cfc43..4af741f8c4f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13094,6 +13094,8 @@ self: super: with self; {
 
   ukrainealarm = callPackage ../development/python-modules/ukrainealarm { };
 
+  ulid = callPackage ../development/python-modules/ulid { };
+
   ulid-transform = callPackage ../development/python-modules/ulid-transform { };
 
   ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
