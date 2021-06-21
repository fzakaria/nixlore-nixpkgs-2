From: "Ethan Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libdecsync: init at 1.7.1
Date: Mon, 21 Jun 2021 05:28:56 +0000
Message-ID: <127632.patch.850a7fb1c4ea@nixpkgs.nixlore.dev>
In-Reply-To: <127632@nixpkgs.nixlore.dev>
References: <127632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127632/commits/850a7fb1c4eac9861ff0869127123204fdb12857
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libdecsync/default.nix     | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/libdecsync/default.nix

diff --git a/pkgs/development/python-modules/libdecsync/default.nix b/pkgs/development/python-modules/libdecsync/default.nix
new file mode 100644
index 000000000000..e01ada6e9265
--- /dev/null
+++ b/pkgs/development/python-modules/libdecsync/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "libdecsync";
+  version = "1.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "IcdOOgkj3sfLuP+pkSEaHmqot+km3wLJNx+H/4ONz+g=";
+  };
+
+  meta = with lib; {
+    description = "libdecsync is a Python3 wrapper around libdecsync for synchronizing using DecSync";
+    homepage = "https://github.com/39aldo39/libdecsync-bindings-python3";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a5e0e98f2a5..c72acb263fc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3959,6 +3959,8 @@ in {
 
   libcst = callPackage ../development/python-modules/libcst { };
 
+  libdecsync = callPackage ../development/python-modules/libdecsync { };
+
   libevdev = callPackage ../development/python-modules/libevdev { };
 
   libfdt = toPythonModule (pkgs.dtc.override {
