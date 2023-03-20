From: "Xel" <mcfrankline@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] countryfetch: init at unstable-2022-03-11
Date: Mon, 20 Mar 2023 13:38:17 +0000
Message-ID: <222194.patch.3101e8d7e34e@nixpkgs.nixlore.dev>
In-Reply-To: <222194@nixpkgs.nixlore.dev>
References: <222194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222194/commits/3101e8d7e34e58ff0ed792af473601d3ed840f6a
X-GitHub-Login: xel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/countryfetch/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/countryfetch/default.nix

diff --git a/pkgs/tools/misc/countryfetch/default.nix b/pkgs/tools/misc/countryfetch/default.nix
new file mode 100644
index 000000000000..5895b5a19b27
--- /dev/null
+++ b/pkgs/tools/misc/countryfetch/default.nix
@@ -0,0 +1,25 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "countryfetch";
+  version = "unstable-2023-03-11"; 
+
+  src = fetchFromGitHub {
+    owner = "CondensedMilk7";
+    repo = pname;
+    rev = "6ad9f39743f73e61a749e535a00dade5158744b7";
+    sha256 = "1qiv1r6rs0xax964khsb7v7hz0r2siy94gyy420qgak3rpjs8mwg"; 
+  };
+
+  vendorSha256 = "hHojtd0UZAov1mhNCudWm2GVEVlKqGculxaszwfea5Q=";
+
+  subPackages = [ "cmd/countryfetch" ];
+
+  meta = with lib; {
+    description = "A CLI tool to fetch information about countries";
+    homepage = "https://github.com/CondensedMilk7/countryfetch";
+    license = licenses.mit;
+    maintainers = with maintainers; [ xel ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c33c8bba2220..f92b76ab495a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -465,8 +465,10 @@ with pkgs;
   confy = callPackage ../applications/misc/confy { };
 
   coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
-
+   
   copilot-cli = callPackage ../tools/admin/copilot-cli { };
+  
+  countryfetch = callPackage ../tools/misc/countryfetch { };
 
   cp437 = callPackage ../tools/misc/cp437 { };
 
