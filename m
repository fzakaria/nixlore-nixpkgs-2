From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarsi: init at 0.1.0
Date: Sat, 22 Apr 2023 13:57:33 +0000
Message-ID: <227619.patch.cbf6ac668208@nixpkgs.nixlore.dev>
In-Reply-To: <227619@nixpkgs.nixlore.dev>
References: <227619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227619/commits/cbf6ac668208c9d40ba13d829e688ee076caa1be
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yarsi/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/misc/yarsi/default.nix

diff --git a/pkgs/tools/misc/yarsi/default.nix b/pkgs/tools/misc/yarsi/default.nix
new file mode 100644
index 000000000000..6076d2e26a0f
--- /dev/null
+++ b/pkgs/tools/misc/yarsi/default.nix
@@ -0,0 +1,21 @@
+{ lib, rustPlatform, fetchCrate }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yarsi";
+  version = "0.1.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-jyiKB2VdCRUzLjD8XaFQOIkgI6gE8uM0ztx4vqd6SrM=";
+  };
+
+  cargoSha256 = "sha256-yr43w53SrdFR2LhYwt6lh4mdNV98vc8XEAFn2JUsfn8=";
+
+
+  meta = with lib; {
+    description = "Yet another rust system info fetch. ";
+    homepage = "https://github.com/bytehunt/yarsi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mrtuxa ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 909612e042c1..0f8aaa139da8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40060,4 +40060,6 @@ with pkgs;
   zf = callPackage ../tools/misc/zf { };
 
   isolate = callPackage ../tools/security/isolate { };
+  
+  yarsi = callPackage ../tools/misc/yarsi { };
 }
