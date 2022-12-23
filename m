From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3.pkgs.cli-formatter: init at 1.2.0
Date: Fri, 23 Dec 2022 13:03:14 +0000
Message-ID: <207413.patch.16d07f4ad6be@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/16d07f4ad6bed87abae8218c1fc077abbb2b8462
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cli-formatter/default.nix    | 17 +++++++++++++++++
 pkgs/top-level/python-packages.nix              |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/cli-formatter/default.nix

diff --git a/pkgs/development/python-modules/cli-formatter/default.nix b/pkgs/development/python-modules/cli-formatter/default.nix
new file mode 100644
index 000000000000..b11b72934afa
--- /dev/null
+++ b/pkgs/development/python-modules/cli-formatter/default.nix
@@ -0,0 +1,17 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "cli-formatter";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Vpi2R0DHL9ouxsEtcyJx+reMjItlvtihfbMxJbECfak=";
+  };
+
+  meta = {
+    description = "Utility for formatting console output for cli scripts";
+    homepage = "https://github.com/wahlflo/cli-formatter";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.symphorien ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 405b9de1c9db..722c750e8c1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1815,6 +1815,8 @@ self: super: with self; {
 
   clize = callPackage ../development/python-modules/clize { };
 
+  cli-formatter = callPackage ../development/python-modules/cli-formatter { };
+
   clldutils = callPackage ../development/python-modules/clldutils { };
 
   cloudflare = callPackage ../development/python-modules/cloudflare { };
