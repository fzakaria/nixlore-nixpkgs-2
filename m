From: "Dmitriy Pleshevskiy" <dmitriy@ideascup.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: init at 0.0.13
Date: Thu, 24 Nov 2022 07:57:34 +0000
Message-ID: <202648.patch.620e693d01d4@nixpkgs.nixlore.dev>
In-Reply-To: <202648@nixpkgs.nixlore.dev>
References: <202648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202648/commits/620e693d01d475b090a74e6c071f21d94ed6b1be
X-GitHub-Login: pleshevskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/d2/default.nix | 34 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/d2/default.nix

diff --git a/pkgs/development/tools/d2/default.nix b/pkgs/development/tools/d2/default.nix
new file mode 100644
index 000000000000..487f09879972
--- /dev/null
+++ b/pkgs/development/tools/d2/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+}:
+
+buildGoModule {
+  pname = "d2";
+  version = "0.0.13";
+
+  src = fetchFromGitHub {
+    owner = "terrastruct";
+    repo = "d2";
+    rev = "v0.0.13";
+    sha256 = "sha256-2abGQmgwqxWFk7NScdgfEjRYZF2rw8kxTKRwcl2LRg0=";
+  };
+
+  vendorHash = "sha256-/BEl4UqOL4Ux7I2eubNH2YGGl4DxntpI5WN9ggvYu80=";
+
+  nativeBuildInputs = [ git ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  # This environment variable is required to pass the tests
+  TESTDATA_ACCEPT = 1;
+
+  meta = with lib; {
+    description = "Modern diagram scripting language that turns text to diagrams";
+    homepage = "https://d2lang.com/";
+    platforms = platforms.all;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ pleshevskiy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 173dd01288bd..05446025f254 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -448,6 +448,8 @@ with pkgs;
 
   cryptowatch-desktop = callPackage ../applications/finance/cryptowatch { };
 
+  d2 = callPackage ../development/tools/d2 { };
+
   databricks-sql-cli = python3Packages.callPackage ../applications/misc/databricks-sql-cli { };
 
   datalad = callPackage ../applications/version-management/datalad { };
