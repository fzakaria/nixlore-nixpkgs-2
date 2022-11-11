From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grace: init at 0.0.1
Date: Fri, 11 Nov 2022 01:25:09 +0000
Message-ID: <200624.patch.acf26616d722@nixpkgs.nixlore.dev>
In-Reply-To: <200624@nixpkgs.nixlore.dev>
References: <200624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200624/commits/acf26616d7221793cf6f0f8c7f7690169eb3ba32
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/grace/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/misc/grace/default.nix

diff --git a/pkgs/development/tools/misc/grace/default.nix b/pkgs/development/tools/misc/grace/default.nix
new file mode 100644
index 000000000000..8ee4223aa072
--- /dev/null
+++ b/pkgs/development/tools/misc/grace/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "grace";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "liamg";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ZNQORv17O8FuT33TM59IotiTG8thw3Gy9UyiC6mX5qI=";
+  };
+
+  vendorHash = "sha256-jFwf2npUfQae4naufIMymQa0izlKOTrXskkk+zLS5Lw=";
+
+  meta = with lib; {
+    homepage = "https://github.com/liamg/grace";
+    description = "strace with colours";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ newam ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7c13687ae8b..1db708fa70eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18052,6 +18052,8 @@ with pkgs;
 
   grabserial = callPackage ../development/tools/grabserial { };
 
+  grace = callPackage ../development/tools/misc/grace { };
+
   mypy = with python3Packages; toPythonApplication mypy;
 
   mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
