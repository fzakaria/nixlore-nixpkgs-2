From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.roundrobin: init at 0.0.4
Date: Sat, 05 Nov 2022 19:10:33 +0000
Message-ID: <199746.patch.2a0142a0833d@nixpkgs.nixlore.dev>
In-Reply-To: <199746@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746/commits/2a0142a0833d020994b000927d2c62abe0d0b8f1
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roundrobin/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/roundrobin/default.nix

diff --git a/pkgs/development/python-modules/roundrobin/default.nix b/pkgs/development/python-modules/roundrobin/default.nix
new file mode 100644
index 000000000000..c327201b9f46
--- /dev/null
+++ b/pkgs/development/python-modules/roundrobin/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "roundrobin";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "linnik";
+    repo = pname;
+    rev = version;
+    hash = "sha256-eedE4PE43sbJE/Ktrc31KjVdfqe2ChKCYUNIl7fir0E=";
+  };
+
+  meta = with lib; {
+    description = "This is rather small collection of round robin utilites";
+    homepage = "https://github.com/linnik/roundrobin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shyim ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62262f520289..78754d64c1b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6121,6 +6121,8 @@ self: super: with self; {
 
   lockfile = callPackage ../development/python-modules/lockfile { };
 
+  locustio = callPackage ../development/python-modules/locustio { };
+
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
   logbook = callPackage ../development/python-modules/logbook { };
@@ -11176,6 +11178,8 @@ self: super: with self; {
 
   routeros-api = callPackage ../development/python-modules/routeros-api { };
 
+  roundrobin = callPackage ../development/python-modules/roundrobin { };
+
   routes = callPackage ../development/python-modules/routes { };
 
   rova = callPackage ../development/python-modules/rova { };
