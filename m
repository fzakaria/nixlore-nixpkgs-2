From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeema: init at 1.7.0
Date: Wed, 09 Feb 2022 17:04:45 +0000
Message-ID: <158803.patch.678d0334b9c9@nixpkgs.nixlore.dev>
In-Reply-To: <158803@nixpkgs.nixlore.dev>
References: <158803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158803/commits/678d0334b9c922d607ac684dfcc378eb55856c4f
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/skeema/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/misc/skeema/default.nix

diff --git a/pkgs/tools/misc/skeema/default.nix b/pkgs/tools/misc/skeema/default.nix
new file mode 100644
index 000000000000..dcfe64222b1e
--- /dev/null
+++ b/pkgs/tools/misc/skeema/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "skeema";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "skeema";
+    repo = "skeema";
+    rev = "v${version}";
+    sha256 = "1a75vixrpidim641809nj931r73zvbj2rsls7d80z7w87maav51m";
+  };
+
+  vendorSha256 = null;
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Declarative pure-SQL schema management for MySQL and MariaDB";
+    homepage = "https://www.skeema.io/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ humancalico ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21e9c3b1f907..5eb63f5cc1c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9701,6 +9701,8 @@ with pkgs;
 
   sixpair = callPackage ../tools/misc/sixpair {};
 
+  skeema = callPackage ../tools/misc/skeema { };
+
   skippy-xd = callPackage ../tools/X11/skippy-xd {};
 
   sks = callPackage ../servers/sks { };
