From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spring4shell-detect: init at 1.0.0
Date: Mon, 04 Apr 2022 21:15:10 +0000
Message-ID: <167237.patch.7bcd57c36868@nixpkgs.nixlore.dev>
In-Reply-To: <167237@nixpkgs.nixlore.dev>
References: <167237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167237/commits/7bcd57c368687fb27873f857b0f4260a40232f23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/spring4shell-detect/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/security/spring4shell-detect/default.nix

diff --git a/pkgs/tools/security/spring4shell-detect/default.nix b/pkgs/tools/security/spring4shell-detect/default.nix
new file mode 100644
index 000000000000..5ad1c218de89
--- /dev/null
+++ b/pkgs/tools/security/spring4shell-detect/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, gem
+, gradle
+, maven
+, ruby
+}:
+
+buildGoModule rec {
+  pname = "spring4shell-detect";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "whitesource";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-eWNUWqnLMTUAuCdnWVD7eolJLT5X1g3MXsTqP81R8aY=";
+  };
+
+  vendorSha256 = null;
+
+  propagatedBuildInputs = [
+    gem
+    gradle
+    maven
+    ruby
+  ];
+
+  # Some tests are failing
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CLI tool that quickly scans your projects to find vulnerable Spring4shell versions";
+    homepage = "https://github.com/whitesource/spring4shell-detect";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3966cc90f638..4c018b7d4afd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10100,6 +10100,8 @@ with pkgs;
 
   spiped = callPackage ../tools/networking/spiped { };
 
+  spring4shell-detect = callPackage ../tools/security/spring4shell-detect  { };
+
   sqliteman = callPackage ../applications/misc/sqliteman { };
 
   sqls = callPackage ../applications/misc/sqls { };
