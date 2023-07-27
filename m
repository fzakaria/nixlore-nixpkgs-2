From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsh: init at 4.11.0
Date: Thu, 27 Jul 2023 22:09:13 +0000
Message-ID: <245794.patch.597dcc7df622@nixpkgs.nixlore.dev>
In-Reply-To: <245794@nixpkgs.nixlore.dev>
References: <245794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245794/commits/597dcc7df62296f82d2ceab898bc7c1b2683beee
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tlsh/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/security/tlsh/default.nix

diff --git a/pkgs/tools/security/tlsh/default.nix b/pkgs/tools/security/tlsh/default.nix
new file mode 100644
index 000000000000..b3d2cce9bbc5
--- /dev/null
+++ b/pkgs/tools/security/tlsh/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "tlsh";
+  version = "4.11.0";
+
+  src = fetchFromGitHub {
+    owner = "trendmicro";
+    repo = "tlsh";
+    rev = version;
+    hash = "sha256-m4DhhfIAAXSjZYTg5iQ4h9flrL6j9HGNn8AN89hQ94M=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Trend Micro Locality Sensitive Hash";
+    homepage = "https://tlsh.org/";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ snicket2100 ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df84821efaa0..f5fcaf977798 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13538,6 +13538,8 @@ with pkgs;
 
   tlsclient = callPackage ../tools/admin/tlsclient { };
 
+  tlsh = callPackage ../tools/security/tlsh { };
+
   tlsx = callPackage ../tools/security/tlsx { };
 
   tmate = callPackage ../tools/misc/tmate { };
