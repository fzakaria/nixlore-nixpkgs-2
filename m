From: "Johannes Arnold" <johannes.arnold@stud.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.picosnitch: init at 0.9.0
Date: Tue, 04 Jan 2022 18:12:14 +0000
Message-ID: <153499.patch.ab992cfbadf7@nixpkgs.nixlore.dev>
In-Reply-To: <153499@nixpkgs.nixlore.dev>
References: <153499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153499/commits/ab992cfbadf7ab77c94d92454f546bd1b17e3f96
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/picosnitch/default.nix | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/picosnitch/default.nix

diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
new file mode 100644
index 000000000000..44a31c33133f
--- /dev/null
+++ b/pkgs/tools/networking/picosnitch/default.nix
@@ -0,0 +1,24 @@
+{ lib, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "picosnitch";
+  version = "0.9.0";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "e56aef62f0f9a48a346f02a96362b0e655cc754ebacaf58cb1632e602463d365";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ psutil dbus-python requests ];
+
+  pythonImportsCheck = [ "picosnitch" ];
+
+  meta = with lib; {
+    description = "Tool for Linux to help protect your privacy";
+    homepage = "https://github.com/elesiuta/picosnitch";
+    changelog = "https://github.com/elesiuta/picosnitch/releases";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.j0hax ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0d9bfc19fab..740c4faad71f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27890,6 +27890,8 @@ with pkgs;
 
   picoloop = callPackage ../applications/audio/picoloop { };
 
+  picosnitch = callPackage ../tools/networking/picosnitch { };
+
   pidgin = callPackage ../applications/networking/instant-messengers/pidgin {
     withOpenssl = config.pidgin.openssl or true;
     withGnutls = config.pidgin.gnutls or false;
