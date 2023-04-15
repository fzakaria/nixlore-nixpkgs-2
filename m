From: "Mrityunjay Saxena" <mrityunjaysaxena1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlboiler: init at 4.14.2
Date: Sat, 15 Apr 2023 11:40:38 +0000
Message-ID: <226268.patch.cce7ae91050c@nixpkgs.nixlore.dev>
In-Reply-To: <226268@nixpkgs.nixlore.dev>
References: <226268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226268/commits/cce7ae91050ceaad9b8e02762920f1f05b457080
X-GitHub-Login: mrityunjaygr8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqlboiler/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/sqlboiler/default.nix

diff --git a/pkgs/development/tools/sqlboiler/default.nix b/pkgs/development/tools/sqlboiler/default.nix
new file mode 100644
index 000000000000..491700ab3764
--- /dev/null
+++ b/pkgs/development/tools/sqlboiler/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "sqlboiler";
+  version = "4.14.2";
+
+  src = fetchFromGitHub {
+    owner = "volatiletech";
+    repo = "sqlboiler";
+    rev = "v${version}";
+    sha256 = "sha256-d3SML1cm+daYU5dEuwSXSsKwsJHxGuOEbwCvYfsMcFI=";
+  };
+
+  vendorSha256 = "sha256-/z5l+tgQuYBZ0A99A8CoTuqTSfnM52R43ppFrooRgOM=";
+
+  tags = [ "mysql" "go" "golang" "postgres" "orm" "database" "postgresql" "mssql" "sqlite3" "sqlboiler" ];
+
+  doCheck = false;
+
+
+  meta = with lib; {
+    homepage = "https://github.com/volatiletech/sqlboiler";
+    description = "Generate a Go ORM tailored to your database schema.";
+    maintainers = with maintainers; [ mrityunjaygr8 ];
+    license = licenses.bsd3;
+    mainProgram = "sqlboiler";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261872100c73..1499e715cfa7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12289,6 +12289,8 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
+  sqlboiler = callPackage ../development/tools/sqlboiler { };
+
   ssh-askpass-fullscreen = callPackage ../tools/networking/ssh-askpass-fullscreen { };
 
   sshguard = callPackage ../tools/security/sshguard { };
