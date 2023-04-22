From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yarsi: init at 0.1.0
Date: Sat, 22 Apr 2023 11:35:09 +0000
Message-ID: <227597.patch.44c30a32dbd8@nixpkgs.nixlore.dev>
In-Reply-To: <227597@nixpkgs.nixlore.dev>
References: <227597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227597/commits/44c30a32dbd8acea3a57f175d31de0cd154a33b6
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yarsi/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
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
