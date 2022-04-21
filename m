From: "Richard Halford" <richard@xhalford.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godo: init at v0.12.1
Date: Thu, 21 Apr 2022 13:15:29 +0000
Message-ID: <169582.patch.0507e568f322@nixpkgs.nixlore.dev>
In-Reply-To: <169582@nixpkgs.nixlore.dev>
References: <169582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169582/commits/0507e568f322d967fa4180d6103674e0de1db5a1
X-GitHub-Login: rsHalford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/godo/default.nix | 28 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/godo/default.nix

diff --git a/pkgs/applications/misc/godo/default.nix b/pkgs/applications/misc/godo/default.nix
new file mode 100644
index 000000000000..6efea2872d6a
--- /dev/null
+++ b/pkgs/applications/misc/godo/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "godo";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "rsHalford";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-82D51zWt9FlpqR69zhzZHn8v+xAwnHdxooM15oJLNd4=";
+  };
+
+  vendorSha256 = "sha256-jdAaHsOREHRAv9/CuEy6UVBjROwC1sZ9MTgvOsHW//I=";
+
+  meta = with lib; {
+    description = "A command line todo list application";
+    homepage = "https://github.com/rsHalford/godo";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ rsHalford ];
+    platforms = platforms.linux;
+    changelog = "https://github.com/rsHalford/godo/blob/v${version}/CHANGELOG.md";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa8504c48010..7a6336bd384a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -361,6 +361,8 @@ with pkgs;
 
   glade = callPackage ../development/tools/glade { };
 
+  godo = callPackage ../applications/misc/godo { };
+
   gojq = callPackage ../development/tools/gojq { };
 
   gpick = callPackage ../tools/misc/gpick { };
