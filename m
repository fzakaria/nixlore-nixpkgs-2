From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stuffbin: init at 1.1.0
Date: Tue, 07 Jul 2020 06:20:42 +0000
Message-ID: <92550.patch.7ad220bd18db@nixpkgs.nixlore.dev>
In-Reply-To: <92550@nixpkgs.nixlore.dev>
References: <92550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92550/commits/7ad220bd18db34487da21858843fdb961b9f1761
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stuffbin/default.nix | 25 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/stuffbin/default.nix

diff --git a/pkgs/development/tools/stuffbin/default.nix b/pkgs/development/tools/stuffbin/default.nix
new file mode 100644
index 000000000000..c42cbae77ca1
--- /dev/null
+++ b/pkgs/development/tools/stuffbin/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "stuffbin";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "knadh";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "12nx1ymhbz2vkc8bm4dbl3j0ksgv86rg330grh5l6afv3qvb3g9k";
+  };
+
+  subPackages = [ "stuffbin" ];
+
+  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+
+  meta = with lib; {
+    homepage = "https://github.com/knadh/stuffbin";
+    description = "Compress and embed static files and assets into Go binaries and access them with a virtual file system in production";
+    maintainers = with maintainers; [ RaghavSood ];
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35ad62548bc8..b35b696cf357 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17550,6 +17550,8 @@ in
 
   iferr = callPackage ../development/tools/iferr { };
 
+  stuffbin = callPackage ../development/tools/stuffbin { };
+
   go-bindata = callPackage ../development/tools/go-bindata { };
 
   go-bindata-assetfs = callPackage ../development/tools/go-bindata-assetfs { };
